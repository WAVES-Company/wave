import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:wave/storage/model/statistics_model.dart';
import 'package:wave/storage/secure_key.dart';

class SecureStatisticsStorageService {
  static const _storage = FlutterSecureStorage();
  static const String _statsKey = SecureKeys.statistics;

  static Future<StatisticsModel> getStats() async {
    final data = await _storage.read(key: _statsKey);
    if (data == null) {
      return StatisticsModel(streakDays: 0, lastCompletedDay: null);
    }
    return StatisticsModel.fromJson(jsonDecode(data));
  }

  static Future<void> saveStats(StatisticsModel stats) async {
    await _storage.write(
      key: _statsKey,
      value: jsonEncode(stats.toJson()),
    );
  }
}

// this code was written by WAVES