import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wave/storage/secure.dart';

class AiTipService {
  static const _storage = FlutterSecureStorage();
  static const _prefix = 'wave_ai_tip_v1_';
  static const _ttl = Duration(hours: 18);

  static final ValueNotifier<Map<String, String>> tipNotifier =
      ValueNotifier<Map<String, String>>({});

  static String? peek(String scopeKey) => tipNotifier.value[scopeKey];

  static Future<String?> getCached(String scopeKey) async {
    final mem = tipNotifier.value[scopeKey];
    if (mem != null && mem.isNotEmpty) return mem;

    final raw = await _storage.read(key: '$_prefix$scopeKey');
    if (raw == null || raw.isEmpty) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final tip = map['tip'] as String? ?? '';
      final fp = map['fingerprint'] as String? ?? '';
      final at = DateTime.tryParse(map['at'] as String? ?? '');
      if (tip.isEmpty || at == null) return null;
      if (DateTime.now().difference(at) > _ttl) return null;

      final next = Map<String, String>.from(tipNotifier.value);
      next[scopeKey] = tip;
      tipNotifier.value = next;
      _lastFp[scopeKey] = fp;
      return tip;
    } catch (_) {
      return null;
    }
  }

  static final Map<String, String> _lastFp = {};
  static final Set<String> _inflight = {};
  static Future<String?> ensureTip({
    required String scopeKey,
    required String fingerprint,
    required String localeCode,
    required Map<String, dynamic> contextPayload,
  }) async {
    if (!await SecureStorageService.isSubscribed()) return null;

    final cached = await getCached(scopeKey);
    if (cached != null) return cached;
    if (_inflight.contains(scopeKey)) return peek(scopeKey);
    _inflight.add(scopeKey);

    try {
      final lang = localeCode == 'ru' ? 'Russian' : 'English';
      final prompt = localeCode == 'ru'
          ? 'Напиши 1 или 2 короткие полезные подсказки (каждая максимум 2 предложения) '
              'по данным ниже. Если две — раздели строго символами ||| . '
              'Только текст, без заголовков и markdown. Язык: русский.'
          : 'Write 1 or 2 short helpful tips (each max 2 sentences) from the data below. '
              'If two, separate them with exactly ||| . '
              'Tip text only, no titles or markdown. Language: $lang.';

      final response = await Supabase.instance.client.functions.invoke(
        'clever-endpoint',
        body: {
          'mode': 'tip',
          'messages': [
            {'role': 'user', 'content': prompt},
          ],
          ...contextPayload,
          'locale': localeCode,
        },
      );

      final data = response.data as Map<String, dynamic>? ?? {};
      if (data['error'] != null) return cached;

      String tip = (data['response'] as String?)?.trim() ?? '';
      if (tip.isEmpty && data['reply'] is String) {
        tip = (data['reply'] as String).trim();
      }
      if (tip.isEmpty && data['message'] is String) {
        tip = (data['message'] as String).trim();
      }

      tip = tip
          .replaceAll(RegExp(r'^```[\s\S]*?```'), '')
          .replaceAll(RegExp(r'\*\*'), '')
          .trim();
      if (tip.length > 420) tip = '${tip.substring(0, 417)}…';
      if (tip.isEmpty) return cached;

      await _storage.write(
        key: '$_prefix$scopeKey',
        value: jsonEncode({
          'tip': tip,
          'fingerprint': fingerprint,
          'at': DateTime.now().toIso8601String(),
        }),
      );
      _lastFp[scopeKey] = fingerprint;
      final next = Map<String, String>.from(tipNotifier.value);
      next[scopeKey] = tip;
      tipNotifier.value = next;
      return tip;
    } catch (_) {
      return cached;
    } finally {
      _inflight.remove(scopeKey);
    }
  }

  static Future<void> clearScope(String scopeKey) async {
    await _storage.delete(key: '$_prefix$scopeKey');
    final next = Map<String, String>.from(tipNotifier.value);
    next.remove(scopeKey);
    tipNotifier.value = next;
    _lastFp.remove(scopeKey);
  }

  static Future<void> clearAll() async {
    for (final key in tipNotifier.value.keys.toList()) {
      await _storage.delete(key: '$_prefix$key');
    }
    tipNotifier.value = {};
    _lastFp.clear();
  }
}

// this code was written by WAVES