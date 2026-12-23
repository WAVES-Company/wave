import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:wave/services/data_sync_service.dart';
import 'package:wave/storage/model/wave_agent_model.dart';
export 'package:wave/storage/model/wave_agent_model.dart';

class SecureWaveAgentStorageService {
  static const _storage = FlutterSecureStorage();
  static const _agentStorageKey = 'wave_agent_profile_secure_data';

  static final ValueNotifier<WaveAgentProfile> notifier =
      ValueNotifier<WaveAgentProfile>(WaveAgentProfile());

  static Future<void> init() async {
    await getProfile();
  }

  static ({String iv, String ct})? _parseStored(String rawData) {
    final trimmed = rawData.trim();
    if (trimmed.startsWith('{')) {
      final map = jsonDecode(trimmed);
      if (map is Map && map['iv'] is String && map['ct'] is String) {
        return (iv: map['iv'] as String, ct: map['ct'] as String);
      }
      return null;
    }
    final idx = trimmed.lastIndexOf(':');
    if (idx <= 0 || idx == trimmed.length - 1) return null;
    return (iv: trimmed.substring(0, idx), ct: trimmed.substring(idx + 1));
  }

  static Future<WaveAgentProfile> getProfile() async {
    try {
      final rawData = await _storage.read(key: _agentStorageKey);
      if (rawData == null || rawData.isEmpty) {
        return notifier.value;
      }

      final parsed = _parseStored(rawData);
      if (parsed == null) return notifier.value;
      await CryptoEngine.initLocalKey();

      final decryptedJson =
          await CryptoEngine.decryptString(parsed.ct, parsed.iv);
      if (decryptedJson.isEmpty) return notifier.value;

      final decoded = jsonDecode(decryptedJson);
      if (decoded is Map<String, dynamic>) {
        final profile = WaveAgentProfile.fromJson(decoded);
        notifier.value = profile;
        return profile;
      }
      return notifier.value;
    } catch (e) {
      debugPrint('Error reading Wave Agent profile: $e');
      return notifier.value;
    }
  }

  static Future<WaveAgentProfile> saveProfile({
    required String name,
    required Color color,
    DateTime? updatedAt,
  }) async {
    final trimmedName = name.trim().isEmpty ? 'Wave Agent' : name.trim();
    final profile = WaveAgentProfile(
      name: trimmedName,
      colorValue: color.toARGB32(),
      updatedAt: updatedAt ?? DateTime.now().toUtc(),
    );
    notifier.value = profile;

    try {
      await CryptoEngine.initLocalKey();
      final rawString = jsonEncode(profile.toJson());
      final encData = await CryptoEngine.encryptString(rawString);
      final payload = jsonEncode({
        'iv': encData['iv'].toString(),
        'ct': encData['ciphertext'].toString(),
      });
      await _storage.write(key: _agentStorageKey, value: payload);
    } catch (e) {
      debugPrint('Error saving Wave Agent profile: $e');
    }

    return profile;
  }

  static Future<void> clear() async {
    await _storage.delete(key: _agentStorageKey);
    notifier.value = WaveAgentProfile();
  }
}

// this code was written by WAVES