import 'package:shared_preferences/shared_preferences.dart';
import 'package:wave/pages/homepage/profile/settingapp/notifications.dart';
import 'package:wave/services/data_sync_service.dart';
import 'package:wave/services/device_service.dart';
import 'package:wave/storage/secure.dart';
import 'package:wave/storage/secure_wave_agent.dart';
import 'package:wave/services/ai_tip_service.dart';
import 'package:wave/storage/secure_year_wrap.dart';

class LocalUserWipe {
  static Future<void> wipe({bool clearDevicePrefs = true}) async {
    try {
      await SecureStorageService.deleteLocalAvatar();
    } catch (_) {}

    try {
      await SecureStorageService.clear();
    } catch (_) {}

    try {
      await SecureWaveAgentStorageService.clear();
    } catch (_) {}

    try {
      await SecureYearWrapStorage.clear();
    } catch (_) {}

    try {
      await AiTipService.clearAll();
    } catch (_) {}

    try {
      await NotificationPreferences.clearAll();
    } catch (_) {}

    if (clearDevicePrefs) {
      try {
        await DeviceService.clearLocal();
      } catch (_) {}
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys().toList();
      for (final key in keys) {
        if (key.startsWith('goal_tasks_') ||
            key.startsWith('wave_device_id_') ||
            key.startsWith('wave_device_ack_') ||
            key.startsWith('wave_device_days_') ||
            key.startsWith('permission_intro_') ||
            key.startsWith('home_banner_') ||
            key.startsWith('announcement_') ||
            key == 'notifications_enabled' ||
            key == 'sound_enabled' ||
            key == 'vibration_enabled' ||
            key == 'show_text_enabled' ||
            key == 'stats_card_order_v1') {
          await prefs.remove(key);
        }
      }
    } catch (_) {}

    try {
      CryptoEngine.forgetLocalKey();
      await CryptoEngine.ensureLocalKey();
    } catch (_) {}
  }
}

// this code was written by WAVES