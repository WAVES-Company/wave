import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wave/services/data_sync_service.dart';
import 'package:wave/storage/model/ai_chat_model.dart';

class SecureAiStorageService {
  static const _storage = FlutterSecureStorage();
  static const _aiStorageKey = 'wave_ai_chats_secure_data';
  static const String defaultSingleChatSessionId = 'wave_single_chat';
  static const Duration defaultHistoryWindow = Duration(hours: 100);

  static Future<void> _tail = Future.value();

  static final List<AiHistoryMessage> _memory = [];
  static String? _memoryOwner;

  static String _currentOwner() {
    try {
      return Supabase.instance.client.auth.currentUser?.id ?? 'guest';
    } catch (_) {
      return 'guest';
    }
  }

  static void _syncMemoryOwner() {
    final owner = _currentOwner();
    if (_memoryOwner != owner) {
      _memory.clear();
      _memoryOwner = owner;
    }
  }

  static String _messageKey(AiHistoryMessage m) =>
      '${m.timestamp.toUtc().toIso8601String()}|${m.isUser}|${m.text}';

  static List<AiHistoryMessage> _union(List<AiHistorySession> sessions) {
    _syncMemoryOwner();
    final unique = <String, AiHistoryMessage>{};
    for (final session in sessions) {
      for (final m in session.messages) {
        unique[_messageKey(m)] = m;
      }
    }
    for (final m in _memory) {
      unique[_messageKey(m)] = m;
    }
    return unique.values.toList()
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  }

  static Future<T> _synchronized<T>(Future<T> Function() action) {
    final run = _tail.then((_) => action());
    _tail = run.then((_) {}, onError: (_) {});
    return run;
  }

  static Future<List<AiHistorySession>> _decrypt(
    String ciphertext,
    String iv,
  ) async {
    final decryptedJson = await CryptoEngine.decryptString(ciphertext, iv);
    if (decryptedJson.isEmpty) {
      throw const FormatException('Decrypted Ai chats data is empty');
    }
    final List decoded = jsonDecode(decryptedJson);
    return decoded.map((e) => AiHistorySession.fromJson(e)).toList();
  }

  static Future<List<AiHistorySession>> _decode(String rawData) async {
    final trimmed = rawData.trim();
    if (trimmed.startsWith('{')) {
      final map = jsonDecode(trimmed) as Map<String, dynamic>;
      return _decrypt('${map['ciphertext']}', '${map['iv']}');
    }

    Object error = const FormatException('Unexpected Ai chats payload format');
    var cut = trimmed.indexOf(':');
    while (cut != -1) {
      try {
        return await _decrypt(
          trimmed.substring(cut + 1),
          trimmed.substring(0, cut),
        );
      } catch (e) {
        error = e;
      }
      cut = trimmed.indexOf(':', cut + 1);
    }
    throw error;
  }

  static Future<List<AiHistorySession>> getSessions() async {
    try {
      final rawData = await _storage.read(key: _aiStorageKey);
      if (rawData == null || rawData.isEmpty) return [];
      return await _decode(rawData);
    } catch (e) {
      print('Error reading Ai chats: $e');
      return [];
    }
  }

  static Future<List<AiHistorySession>> _readForUpdate() async {
    final rawData = await _storage.read(key: _aiStorageKey);
    if (rawData == null || rawData.isEmpty) return [];
    for (var attempt = 0; attempt < 2; attempt++) {
      try {
        return await _decode(rawData);
      } catch (e) {
        print('Error reading Ai chats before update (attempt $attempt): $e');
        await Future<void>.delayed(const Duration(milliseconds: 300));
      }
    }
    await _storage.write(key: '${_aiStorageKey}_backup', value: rawData);
    return [];
  }

  static Future<bool> saveSessions(List<AiHistorySession> sessions) async {
    try {
      final rawString = jsonEncode(sessions.map((s) => s.toJson()).toList());
      final encData = await CryptoEngine.encryptString(rawString);
      final payload = jsonEncode({
        'iv': encData['iv'],
        'ciphertext': encData['ciphertext'],
      });
      await _storage.write(key: _aiStorageKey, value: payload);
      return true;
    } catch (e) {
      print('Error saving Ai chats: $e');
      return false;
    }
  }

  static Future<List<AiHistorySession>> getSessionsForSync() async {
    final messages = _union(await getSessions());
    if (messages.isEmpty) return [];
    return [
      AiHistorySession(
        id: defaultSingleChatSessionId,
        messages: messages,
        updatedAt: messages.last.timestamp,
      ),
    ];
  }

  static Future<void> replaceAllSessions(List<AiHistorySession> sessions) {
    return _synchronized(() async {
      _memory.clear();
      await saveSessions(sessions);
    });
  }

  static Future<List<AiHistoryMessage>> getSingleChatMessages({
    Duration maxAge = defaultHistoryWindow,
  }) async {
    final allMessages = _union(await getSessions());

    final cutoff = DateTime.now().subtract(maxAge);
    return allMessages.where((m) => !m.timestamp.isBefore(cutoff)).toList();
  }

  static Future<AiHistoryPage> getSingleChatPage({
    required DateTime before,
    Duration span = defaultHistoryWindow,
  }) async {
    final all = _union(await getSessions());

    final older = all.where((m) => m.timestamp.isBefore(before)).toList();
    if (older.isEmpty) {
      return const AiHistoryPage(messages: [], hasMore: false);
    }

    final start = older.last.timestamp.subtract(span);
    final page = older.where((m) => !m.timestamp.isBefore(start)).toList();
    final hasMore = older.length > page.length;
    return AiHistoryPage(messages: page, hasMore: hasMore);
  }

  static Future<void> appendSingleChatMessage({
    required String text,
    required bool isUser,
    DateTime? timestamp,
    Duration? keepFor,
  }) {
    return _synchronized(() async {
      final sessions = await _readForUpdate();
      final mergedMessages = _union(sessions);

      final now = timestamp ?? DateTime.now();
      if (keepFor != null) {
        final cutoff = now.subtract(keepFor);
        mergedMessages.removeWhere((m) => m.timestamp.isBefore(cutoff));
      }
      final added = AiHistoryMessage(text: text, isUser: isUser, timestamp: now);
      mergedMessages.add(added);
      _memory.add(added);

      final saved = await saveSessions([
        AiHistorySession(
          id: defaultSingleChatSessionId,
          messages: mergedMessages,
          updatedAt: now,
        ),
      ]);
      if (!saved) {
        print(
          'Ai chats: message kept only in memory, disk write failed',
        );
      }
    });
  }

  static Future<void> mergeServerSessions(
    List<AiHistorySession> serverSessions,
  ) {
    return _synchronized(() async {
      final localSessions = await _readForUpdate();
      final uniqueMessages = <String, AiHistoryMessage>{};

      for (final s in serverSessions) {
        for (final m in s.messages) {
          uniqueMessages[_messageKey(m)] = m;
        }
      }
      for (final m in _union(localSessions)) {
        uniqueMessages[_messageKey(m)] = m;
      }

      final mergedList = uniqueMessages.values.toList()
        ..sort((a, b) => a.timestamp.compareTo(b.timestamp));

      if (mergedList.isEmpty) return;

      await saveSessions([
        AiHistorySession(
          id: defaultSingleChatSessionId,
          messages: mergedList,
          updatedAt: mergedList.last.timestamp,
        ),
      ]);
    });
  }

  static Future<void> saveMessage({
    required String sessionId,
    required String text,
    required bool isUser,
  }) {
    return _synchronized(() async {
      final sessions = await _readForUpdate();
      final sessionIndex = sessions.indexWhere((s) => s.id == sessionId);

      final newMessage = AiHistoryMessage(text: text, isUser: isUser);

      if (sessionIndex != -1) {
        sessions[sessionIndex].messages.add(newMessage);
      } else {
        sessions.add(AiHistorySession(id: sessionId, messages: [newMessage]));
      }

      await saveSessions(sessions);
    });
  }

  static Future<void> deleteSession(String sessionId) {
    return _synchronized(() async {
      final sessions = await _readForUpdate();
      sessions.removeWhere((s) => s.id == sessionId);
      await saveSessions(sessions);
    });
  }

  static Future<void> clearAll() {
    return _synchronized(() async {
      _memory.clear();
      await saveSessions([]);
    });
  }
}

class AiHistoryPage {
  final List<AiHistoryMessage> messages;
  final bool hasMore;

  const AiHistoryPage({required this.messages, required this.hasMore});
}

//this code was written by WAVES