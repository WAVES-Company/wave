import 'dart:async';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:wave/services/device_info.dart';
import 'package:wave/services/web_notifications.dart';

enum DeviceSyncResult { ok, removed, unknown }

class DeviceInfo {
  final String id;
  final String name;
  final String platform;
  final String client;
  final String? country;
  final DateTime? createdAt;
  final DateTime? lastSeen;
  final bool? notifications;

  const DeviceInfo({
    required this.id,
    required this.name,
    required this.platform,
    required this.client,
    this.country,
    this.createdAt,
    this.lastSeen,
    this.notifications,
  });

  factory DeviceInfo.fromMap(Map<String, dynamic> m) => DeviceInfo(
        id: m['id'] as String,
        name: (m['name'] as String?) ?? '',
        platform: (m['platform'] as String?) ?? 'other',
        client: (m['client'] as String?) ?? 'app',
        country: m['country'] as String?,
        createdAt: DateTime.tryParse((m['created_at'] as String?) ?? '')?.toLocal(),
        lastSeen: DateTime.tryParse((m['last_seen'] as String?) ?? '')?.toLocal(),
        notifications: m['notifications'] as bool?,
      );

  String get countryLabel {
    final c = country;
    if (c == null || c.length != 2) return '';
    final up = c.toUpperCase();
    final flag = String.fromCharCodes(up.codeUnits.map((u) => 0x1F1E6 + u - 65));
    return '$flag $up';
  }
}

class DeviceService {
  static const _idPrefix = 'wave_device_id_';
  static const _ackPrefix = 'wave_device_ack_';
  static const _daysPrefix = 'wave_device_days_';
  static const autoTerminateOptions = [7, 30, 90, 180];
  static const defaultAutoTerminateDays = 180;

  static SupabaseClient get _db => Supabase.instance.client;
  static String? get _uid => _db.auth.currentUser?.id;
  static bool _syncing = false;
  static DateTime? _lastSync;
  static RealtimeChannel? _watchChannel;
  static String? _watchDeviceId;
  static void Function()? _onTerminated;

  static Future<String?> currentId() async {
    final uid = _uid;
    if (uid == null) return null;
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('$_idPrefix$uid');
  }

  static Future<bool?> _notificationsState() async {
    if (!kIsWeb) return null;
    try {
      return await webNotificationsGranted();
    } catch (_) {
      return null;
    }
  }

  static bool _isTruthy(dynamic res) => res == true || res == 'true' || res == 1;

  static bool _isFalsy(dynamic res) =>
      res == false || res == 'false' || res == 0;
  static Future<String?> detectCountryCode() async {
    try {
      final tz = await FlutterTimezone.getLocalTimezone();
      final fromTz = _countryFromTimezone(tz);
      if (fromTz != null) return fromTz;
    } catch (_) {}
    final locale = PlatformDispatcher.instance.locale;
    final cc = locale.countryCode;
    if (cc != null && cc.length == 2) return cc.toUpperCase();
    return null;
  }

  static String? _countryFromTimezone(String tz) {
    const exact = <String, String>{
      'Europe/Moscow': 'RU',
      'Europe/Kaliningrad': 'RU',
      'Europe/Samara': 'RU',
      'Europe/Volgograd': 'RU',
      'Europe/Saratov': 'RU',
      'Europe/Ulyanovsk': 'RU',
      'Europe/Astrakhan': 'RU',
      'Europe/Kirov': 'RU',
      'Asia/Yekaterinburg': 'RU',
      'Asia/Omsk': 'RU',
      'Asia/Novosibirsk': 'RU',
      'Asia/Barnaul': 'RU',
      'Asia/Tomsk': 'RU',
      'Asia/Novokuznetsk': 'RU',
      'Asia/Krasnoyarsk': 'RU',
      'Asia/Irkutsk': 'RU',
      'Asia/Chita': 'RU',
      'Asia/Yakutsk': 'RU',
      'Asia/Vladivostok': 'RU',
      'Asia/Sakhalin': 'RU',
      'Asia/Magadan': 'RU',
      'Asia/Kamchatka': 'RU',
      'Asia/Anadyr': 'RU',
      'Europe/Minsk': 'BY',
      'Europe/Kyiv': 'UA',
      'Europe/Kiev': 'UA',
      'Europe/Helsinki': 'FI',
      'Europe/Tallinn': 'EE',
      'Europe/Riga': 'LV',
      'Europe/Vilnius': 'LT',
      'Europe/Warsaw': 'PL',
      'Europe/Berlin': 'DE',
      'Europe/Paris': 'FR',
      'Europe/London': 'GB',
      'Europe/Istanbul': 'TR',
      'Asia/Almaty': 'KZ',
      'Asia/Aqtobe': 'KZ',
      'Asia/Tashkent': 'UZ',
      'Asia/Baku': 'AZ',
      'Asia/Tbilisi': 'GE',
      'Asia/Yerevan': 'AM',
      'America/New_York': 'US',
      'America/Los_Angeles': 'US',
      'America/Chicago': 'US',
      'America/Denver': 'US',
    };
    final hit = exact[tz];
    if (hit != null) return hit;
    if (tz.contains('Moscow')) return 'RU';
    return null;
  }

  static Future<void> _pushDetectedCountry(String deviceId) async {
    final code = await detectCountryCode();
    if (code == null) return;
    try {
      await _db.from('devices').update({'country': code}).eq('id', deviceId);
    } catch (e) {
      debugPrint('[devices] country update skipped: $e');
    }
  }

  static Future<bool> isTerminatedLocally() async {
    final uid = _uid;
    if (uid == null) return false;
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString('$_idPrefix$uid');
    if (id == null) return false;
    try {
      final row = await _db
          .from('devices')
          .select('id')
          .eq('id', id)
          .maybeSingle();
      return row == null;
    } catch (e) {
      debugPrint('[devices] isTerminatedLocally error: $e');
      return false;
    }
  }

  static Future<DeviceSyncResult> sync({bool force = false}) async {
    final uid = _uid;
    if (uid == null || _syncing) return DeviceSyncResult.unknown;
    final last = _lastSync;
    if (!force &&
        last != null &&
        DateTime.now().difference(last) < const Duration(seconds: 8)) {
      if (await isTerminatedLocally()) return DeviceSyncResult.removed;
      return DeviceSyncResult.unknown;
    }
    _syncing = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final desc = describeDevice();
      final notif = await _notificationsState();
      var id = prefs.getString('$_idPrefix$uid');
      if (id != null) {
        final row = await _db
            .from('devices')
            .select('id')
            .eq('id', id)
            .maybeSingle();
        if (row == null) {
          debugPrint('[devices] sync: device row missing → removed');
          return DeviceSyncResult.removed;
        }

        final res = await _db.rpc('touch_device', params: {
          'p_id': id,
          'p_name': desc.name,
          'p_notifications': notif,
        });
        _lastSync = DateTime.now();
        if (_isFalsy(res)) {
          debugPrint('[devices] sync: touch_device=$res → removed');
          return DeviceSyncResult.removed;
        }
        if (!_isTruthy(res)) {
          if (await isTerminatedLocally()) return DeviceSyncResult.removed;
          debugPrint('[devices] sync: touch_device unexpected=$res');
          return DeviceSyncResult.unknown;
        }
      } else {
        id = const Uuid().v4();
        final res = await _db.rpc('register_device', params: {
          'p_id': id,
          'p_name': desc.name,
          'p_platform': desc.platform,
          'p_client': desc.client,
          'p_notifications': notif,
        });
        if (!_isTruthy(res)) return DeviceSyncResult.unknown;
        await prefs.setString('$_idPrefix$uid', id);
        _lastSync = DateTime.now();
        final all = await list();
        if (all != null) {
          await prefs.setStringList(
            '$_ackPrefix$uid',
            all.map((d) => d.id).toList(),
          );
        }
      }
      if (kIsWeb) {
        try {
          await webLinkPushDevice(id);
        } catch (_) {}
      }
      try {
        await _db.rpc('cleanup_inactive_devices', params: {'p_current': id});
      } catch (_) {}
      await _pushDetectedCountry(id);
      return DeviceSyncResult.ok;
    } catch (e) {
      debugPrint('[devices] sync error: $e');
      try {
        if (await isTerminatedLocally()) return DeviceSyncResult.removed;
      } catch (_) {}
      return DeviceSyncResult.unknown;
    } finally {
      _syncing = false;
    }
  }

  static Future<List<DeviceInfo>?> list() async {
    if (_uid == null) return null;
    try {
      final rows = await _db
          .from('devices')
          .select('id, name, platform, client, country, created_at, last_seen, notifications')
          .order('last_seen', ascending: false);
      return rows.map<DeviceInfo>((r) => DeviceInfo.fromMap(r)).toList();
    } catch (_) {
      return null;
    }
  }

  static Future<void> _notifyTerminated({
    required String userId,
    required List<String> deviceIds,
  }) async {
    if (deviceIds.isEmpty) return;
    final payload = {'ids': deviceIds};
    try {
      final existing = _watchChannel;
      final channel = existing ?? _db.channel('device-kick-$userId');
      final temporary = existing == null;
      try {
        await channel.httpSend(event: 'terminate', payload: payload);
      } catch (e) {
        debugPrint('[devices] httpSend kick failed: $e');
        if (!temporary) {
          await channel.sendBroadcastMessage(
            event: 'terminate',
            payload: payload,
          );
        }
      } finally {
        if (temporary) {
          try {
            await _db.removeChannel(channel);
          } catch (_) {}
        }
      }
    } catch (e) {
      debugPrint('[devices] notifyTerminated error: $e');
    }
  }

  static Future<bool> terminate(String id) async {
    final uid = _uid;
    try {
      final res = await _db.rpc('terminate_device', params: {'p_id': id});
      final ok = _isTruthy(res);
      if (ok && uid != null) {
        await _notifyTerminated(userId: uid, deviceIds: [id]);
      }
      debugPrint('[devices] terminate($id) → $res');
      return ok;
    } catch (e) {
      debugPrint('[devices] terminate error: $e');
      return false;
    }
  }

  static Future<bool> terminateOthers() async {
    final uid = _uid;
    final id = await currentId();
    if (id == null) return false;
    try {
      final others = await list();
      final victims = (others ?? [])
          .where((d) => d.id != id)
          .map((d) => d.id)
          .toList();
      await _db.rpc('terminate_other_devices', params: {'p_current': id});
      if (uid != null && victims.isNotEmpty) {
        await _notifyTerminated(userId: uid, deviceIds: victims);
      }
      return true;
    } catch (e) {
      debugPrint('[devices] terminateOthers error: $e');
      return false;
    }
  }

  static Future<void> startWatching(void Function() onTerminated) async {
    final uid = _uid;
    final id = await currentId();
    if (uid == null || id == null) return;

    if (_watchChannel != null &&
        _watchDeviceId == id &&
        _onTerminated != null) {
      _onTerminated = onTerminated;
      return;
    }

    await stopWatching();
    _watchDeviceId = id;
    _onTerminated = onTerminated;

    void handleKick(String? deletedId) {
      if (deletedId != null && deletedId == _watchDeviceId) {
        debugPrint('[devices] kick received for $deletedId');
        _onTerminated?.call();
      }
    }

    final ready = Completer<void>();

    _watchChannel = _db
        .channel('device-kick-$uid')
        .onPostgresChanges(
          event: PostgresChangeEvent.delete,
          schema: 'public',
          table: 'devices',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'id',
            value: id,
          ),
          callback: (_) => handleKick(_watchDeviceId),
        )
        .onBroadcast(
          event: 'terminate',
          callback: (payload) {
            debugPrint('[devices] broadcast payload: $payload');
            final raw = payload['ids'] ?? payload['payload']?['ids'];
            if (raw is List) {
              for (final item in raw) {
                handleKick(item?.toString());
              }
            } else {
              handleKick(
                (payload['id'] ?? payload['payload']?['id'])?.toString(),
              );
            }
          },
        )
        .subscribe((status, error) {
          debugPrint('[devices] watch status=$status error=$error');
          if (status == RealtimeSubscribeStatus.subscribed &&
              !ready.isCompleted) {
            ready.complete();
          }
        });

    try {
      await ready.future.timeout(const Duration(seconds: 8));
    } catch (_) {
      debugPrint('[devices] watch subscribe timeout');
    }
  }

  static Future<void> stopWatching() async {
    final channel = _watchChannel;
    _watchChannel = null;
    _watchDeviceId = null;
    _onTerminated = null;
    if (channel != null) {
      try {
        await _db.removeChannel(channel);
      } catch (_) {}
    }
  }

  static Future<int> getAutoTerminateDays() async {
    final uid = _uid;
    final prefs = await SharedPreferences.getInstance();
    final local = uid == null ? null : prefs.getInt('$_daysPrefix$uid');
    if (uid == null) return defaultAutoTerminateDays;
    try {
      final row = await _db
          .from('device_settings')
          .select('auto_terminate_days')
          .eq('user_id', uid)
          .maybeSingle();
      final days = row?['auto_terminate_days'] as int?;
      if (days != null) {
        await prefs.setInt('$_daysPrefix$uid', days);
        return days;
      }
    } catch (_) {}
    return local ?? defaultAutoTerminateDays;
  }

  static Future<bool> setAutoTerminateDays(int days) async {
    final uid = _uid;
    if (uid == null) return false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('$_daysPrefix$uid', days);
    try {
      await _db.from('device_settings').upsert({
        'user_id': uid,
        'auto_terminate_days': days,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<Set<String>> acknowledged() async {
    final uid = _uid;
    if (uid == null) return {};
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList('$_ackPrefix$uid') ?? const []).toSet();
  }

  static Future<void> acknowledge(String id) async {
    final uid = _uid;
    if (uid == null) return;
    final prefs = await SharedPreferences.getInstance();
    final set = (prefs.getStringList('$_ackPrefix$uid') ?? const []).toSet()..add(id);
    await prefs.setStringList('$_ackPrefix$uid', set.toList());
  }

  static Future<void> clearLocal() async {
    final uid = _uid;
    _lastSync = null;
    await stopWatching();
    if (uid == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_idPrefix$uid');
    await prefs.remove('$_ackPrefix$uid');
    await prefs.remove('$_daysPrefix$uid');
  }

  static Future<void> forget() async {
    final id = await currentId();
    if (id != null) {
      try {
        await _db.from('devices').delete().eq('id', id);
      } catch (_) {}
    }
    await clearLocal();
  }
}

// this code was written by WAVES