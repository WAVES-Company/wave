import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wave/generated/l10n.dart';
import 'package:web/web.dart' as web;

const String _cachePrefix = 'wave_push_rem_';
const String _cacheVersion = 'k3';
const String _dekStorageKey = 'ws_1_0_clean_dek';
const String _showTextPrefKey = 'show_text_enabled';
const String _vapidPublicKey =
    'BHRVBgwYX2FODjWgnY-pq0WXqqEhGasWkTriNhxpqc2pmNlNNNMhxyWpZMwqbAq99W5q3H35UALF2F26qqq6XOU';
bool _pushSubscribed = false;
String? _deviceId;
String? _userKeySetFor;

Future<void> _serverQueue = Future.value();
Future<T?> _enqueue<T>(Future<T> Function() job) {
  final done = Completer<T?>();
  _serverQueue = _serverQueue.then((_) async {
    try {
      done.complete(await job());
    } catch (_) {
      done.complete(null);
    }
  });
  return done.future;
}

Uint8List _b64UrlDecode(String s) =>
    base64Url.decode(s.padRight((s.length + 3) ~/ 4 * 4, '='));

String _b64UrlEncode(JSArrayBuffer? buf) =>
    buf == null ? '' : base64Url.encode(buf.toDart.asUint8List()).replaceAll('=', '');

String _timeZone() {
  try {
    final intl = globalContext['Intl'] as JSObject;
    final fmt = intl.callMethod<JSObject>('DateTimeFormat'.toJS);
    final opts = fmt.callMethod<JSObject>('resolvedOptions'.toJS);
    return (opts['timeZone'] as JSString).toDart;
  } catch (_) {
    return 'UTC';
  }
}

Future<void> _subscribePush() async {
  if (_pushSubscribed) return;
  try {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    final reg = await _registration();
    if (reg == null || !reg.has('pushManager')) return;
    var sub = await reg.pushManager.getSubscription().toDart;
    sub ??= await reg.pushManager
        .subscribe(web.PushSubscriptionOptionsInit(
          userVisibleOnly: true,
          applicationServerKey: _b64UrlDecode(_vapidPublicKey).toJS,
        ))
        .toDart;
    final row = <String, dynamic>{
      'user_id': user.id,
      'endpoint': sub.endpoint,
      'p256dh': _b64UrlEncode(sub.getKey('p256dh')),
      'auth': _b64UrlEncode(sub.getKey('auth')),
      'timezone': _timeZone(),
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };
    final deviceId = _deviceId;
    if (deviceId != null) {
      try {
        await Supabase.instance.client
            .from('push_subscriptions')
            .upsert({...row, 'device_id': deviceId}, onConflict: 'endpoint');
        _pushSubscribed = true;
        return;
      } catch (_) {}
    }
    await Supabase.instance.client.from('push_subscriptions').upsert(row, onConflict: 'endpoint');
    _pushSubscribed = true;
  } catch (e) {
    print('Web push subscribe error: $e');
  }
}

Future<void> _setPushTexts() async {
  final texts = JSObject();
  texts['title'] = S.current.pushTitle.toJS;
  texts['body'] = S.current.pushBody.toJS;
  await _callJs('wavePushSetTexts', texts);
}

bool _hasJs(String name) {
  try {
    return globalContext.has(name);
  } catch (_) {
    return false;
  }
}

Future<void> _callJs(String name, JSAny? arg) async {
  if (!_hasJs(name)) return;
  final r = globalContext.callMethod<JSAny?>(name.toJS, arg);
  if (r != null && r.isA<JSPromise>()) await (r as JSPromise).toDart;
}

Future<bool> _ensureUserKey() async {
  final uid = Supabase.instance.client.auth.currentUser?.id;
  if (uid == null) return false;
  if (_userKeySetFor == uid) return true;
  for (var i = 0; i < 8; i++) {
    try {
      final dek = await const FlutterSecureStorage().read(key: _dekStorageKey);
      if (dek != null && dek.isNotEmpty && _hasJs('wavePushSetUserKey')) {
        await _callJs('wavePushSetUserKey', dek.toJS);
        _userKeySetFor = uid;
        return true;
      }
    } catch (e) {
      print('Web push user key error: $e');
    }
    await Future<void>.delayed(Duration(milliseconds: 200 * (i + 1)));
  }
  return false;
}

Future<void> webSetShowText(bool value) async {
  try {
    await _callJs('wavePushSetShowText', value.toJS);
  } catch (_) {}
}

Future<void> webEnsurePushKey() async {
  try {
    await _setPushTexts();
    final prefs = await SharedPreferences.getInstance();
    await webSetShowText(prefs.getBool(_showTextPrefKey) ?? true);
  } catch (_) {}
  if (!await _ensureUserKey()) return;
  try {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    final rows = await Supabase.instance.client
        .from('push_reminders')
        .select('reminder_id,title,body')
        .eq('user_id', user.id)
        .isFilter('sent_at', null);
    for (final row in rows) {
      final title = row['title'] as String? ?? '';
      final body = row['body'] as String? ?? '';
      if (title.startsWith('enc:v2:') && body.startsWith('enc:v2:')) continue;
      final id = row['reminder_id'];
      if (id is int) {
        _cacheSet(id, null);
      } else if (id is num) {
        _cacheSet(id.toInt(), null);
      }
    }
  } catch (_) {}
}

Future<String> _encrypt(String text) async {
  final p = globalContext.callMethod<JSPromise<JSString>>('wavePushEncrypt'.toJS, text.toJS);
  return (await p.toDart).toDart;
}

Future<bool> _saveServerReminder(int id, String title, String body, DateTime when) async {
  try {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return false;
    final pushTitle = S.current.pushTitle;
    late final String encTitle, encBody;
    try {
      await _setPushTexts();
      if (!await _ensureUserKey()) throw StateError('no account key');
      encTitle = await _encrypt(pushTitle);
      encBody = await _encrypt(body);
      if (!encTitle.startsWith('enc:v2:') || !encBody.startsWith('enc:v2:')) {
        throw StateError('no account key');
      }
    } catch (e) {
      print('Web push reminder save error: $e');
      return false;
    }
    await Supabase.instance.client.from('push_reminders').upsert({
      'user_id': user.id,
      'reminder_id': id,
      'title': encTitle,
      'body': encBody,
      'fire_at': when.toUtc().toIso8601String(),
      'sent_at': null,
    }, onConflict: 'user_id,reminder_id');
    return true;
  } catch (e) {
    print('Web push reminder save error: $e');
    return false;
  }
}

Future<bool> _deleteServerReminders(List<int> ids) async {
  if (ids.isEmpty) return true;
  try {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return false;
    for (var i = 0; i < ids.length; i += 200) {
      final part = ids.sublist(i, i + 200 > ids.length ? ids.length : i + 200);
      await Supabase.instance.client
          .from('push_reminders')
          .delete()
          .eq('user_id', user.id)
          .inFilter('reminder_id', part);
    }
    return true;
  } catch (e) {
    print('Web push reminder delete error: $e');
    return false;
  }
}

bool get _supported => web.window.has('Notification');

Future<bool> webNotificationsGranted() async {
  if (!_supported) return false;
  return web.Notification.permission == 'granted';
}

Future<bool> webRequestNotificationPermission() async {
  if (!_supported) return false;
  try {
    final result = await web.Notification.requestPermission().toDart;
    if (result.toDart == 'granted') {
      await _registration();
      unawaited(_subscribePush());
      return true;
    }
  } catch (e) {
    print('Web notification permission error: $e');
  }
  return false;
}

Future<web.ServiceWorkerRegistration?> _registration() async {
  try {
    if (!web.window.navigator.has('serviceWorker')) return null;
    final container = web.window.navigator.serviceWorker;
    await container.register('notif_sw.js'.toJS).toDart;
    return await container.ready.toDart;
  } catch (e) {
    print('Notification service worker error: $e');
    return null;
  }
}

Future<void> _closeShown(Set<int>? ids) async {
  try {
    if (!web.window.navigator.has('serviceWorker')) return;
    final reg = await web.window.navigator.serviceWorker.getRegistration().toDart;
    if (reg == null) return;
    final list = (await reg.getNotifications().toDart).toDart;
    for (final n in list) {
      final tag = n.tag;
      if (!tag.startsWith('r')) continue;
      final id = int.tryParse(tag.substring(1));
      if (id == null) continue;
      if (ids == null || ids.contains(id)) n.close();
    }
  } catch (e) {
    print('Close notifications error: $e');
  }
}

String? _cacheGet(int id) {
  try {
    return web.window.localStorage.getItem('$_cachePrefix$id');
  } catch (_) {
    return null;
  }
}

void _cacheSet(int id, String? value) {
  try {
    if (value == null) {
      web.window.localStorage.removeItem('$_cachePrefix$id');
    } else {
      web.window.localStorage.setItem('$_cachePrefix$id', value);
    }
  } catch (_) {}
}

void _cacheClear() {
  try {
    final ls = web.window.localStorage;
    final keys = <String>[];
    for (var i = 0; i < ls.length; i++) {
      final k = ls.key(i);
      if (k != null && k.startsWith(_cachePrefix)) keys.add(k);
    }
    for (final k in keys) {
      ls.removeItem(k);
    }
  } catch (_) {}
}

Future<void> webScheduleNotification(int id, String title, String body, DateTime when) async {
  if (!when.isAfter(DateTime.now())) return;
  if (!await webNotificationsGranted()) return;
  unawaited(_subscribePush());
  final userId = Supabase.instance.client.auth.currentUser?.id ?? '';
  final sig = '$_cacheVersion|$userId|${when.toUtc().millisecondsSinceEpoch}|${S.current.pushTitle}|$body';
  if (_cacheGet(id) == sig) return;
  unawaited(_enqueue<bool>(() async {
    if (await _saveServerReminder(id, title, body, when)) _cacheSet(id, sig);
    return true;
  }));
}

void webCancelNotification(int id) {
  _cacheSet(id, null);
  unawaited(_closeShown({id}));
  unawaited(_enqueue(() => _deleteServerReminders([id])));
}

Future<void> webCloseShownNotifications(Iterable<int> ids) => _closeShown(ids.toSet());

Future<bool> webDeleteServerReminders(Iterable<int> ids) async {
  final list = ids.toSet().toList();
  for (final id in list) {
    _cacheSet(id, null);
  }
  final ok = await _enqueue(() => _deleteServerReminders(list));
  return ok ?? false;
}

void webClearReminderCache() => _cacheClear();

Future<void> webCancelAllNotifications() async {
  _cacheClear();
  await _closeShown(null);
  try {
    final reg = web.window.navigator.has('serviceWorker')
        ? await web.window.navigator.serviceWorker.getRegistration().toDart
        : null;
    if (reg != null && reg.has('pushManager')) {
      final sub = await reg.pushManager.getSubscription().toDart;
      if (sub != null) {
        try {
          await Supabase.instance.client
              .from('push_subscriptions')
              .delete()
              .eq('endpoint', sub.endpoint);
        } catch (_) {}
        await sub.unsubscribe().toDart;
      }
    }
  } catch (e) {
    print('Web push unsubscribe error: $e');
  }
  _pushSubscribed = false;
  _deviceId = null;
  _userKeySetFor = null;
  try {
    await _callJs('wavePushClearUserKey', null);
  } catch (_) {}
}

Future<void> webLinkPushDevice(String deviceId) async {
  _deviceId = deviceId;
  try {
    final reg = web.window.navigator.has('serviceWorker')
        ? await web.window.navigator.serviceWorker.getRegistration().toDart
        : null;
    if (reg == null || !reg.has('pushManager')) return;
    final sub = await reg.pushManager.getSubscription().toDart;
    if (sub == null) return;
    await Supabase.instance.client
        .from('push_subscriptions')
        .update({'device_id': deviceId})
        .eq('endpoint', sub.endpoint);
  } catch (_) {}
}

// this code was written by WAVES