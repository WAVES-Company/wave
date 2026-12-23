import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'package:web/web.dart' as web;

class DeviceDescriptor {
  final String name;
  final String platform;
  final String client;
  const DeviceDescriptor(this.name, this.platform, this.client);
}

bool _isMiniApp() {
  try {
    final tg = globalContext['Telegram'] as JSObject?;
    final app = tg?['WebApp'] as JSObject?;
    final data = app?['initData'] as JSString?;
    return (data?.toDart ?? '').isNotEmpty;
  } catch (_) {
    return false;
  }
}

DeviceDescriptor describeDevice() {
  String ua = '';
  int touch = 0;
  try {
    ua = web.window.navigator.userAgent;
    touch = web.window.navigator.maxTouchPoints;
  } catch (_) {}

  String platform = 'other';
  String os = '';
  if (ua.contains('iPhone')) {
    platform = 'ios';
    os = 'iPhone';
  } else if (ua.contains('iPad') || (ua.contains('Macintosh') && touch > 1)) {
    platform = 'ios';
    os = 'iPad';
  } else if (ua.contains('Android')) {
    platform = 'android';
    os = 'Android';
  } else if (ua.contains('Windows')) {
    platform = 'windows';
    os = 'Windows';
  } else if (ua.contains('Macintosh') || ua.contains('Mac OS')) {
    platform = 'macos';
    os = 'macOS';
  } else if (ua.contains('CrOS')) {
    platform = 'linux';
    os = 'ChromeOS';
  } else if (ua.contains('Linux')) {
    platform = 'linux';
    os = 'Linux';
  }

  if (_isMiniApp()) {
    return DeviceDescriptor(os.isEmpty ? 'Telegram' : 'Telegram · $os', platform, 'telegram');
  }

  String browser = '';
  if (ua.contains('YaBrowser')) {
    browser = 'Yandex';
  } else if (ua.contains('Edg')) {
    browser = 'Edge';
  } else if (ua.contains('OPR/') || ua.contains('Opera')) {
    browser = 'Opera';
  } else if (ua.contains('Firefox/') || ua.contains('FxiOS')) {
    browser = 'Firefox';
  } else if (ua.contains('CriOS') || ua.contains('Chrome/')) {
    browser = 'Chrome';
  } else if (ua.contains('Safari/')) {
    browser = 'Safari';
  }

  final parts = [browser, os].where((s) => s.isNotEmpty).join(', ');
  return DeviceDescriptor(parts.isEmpty ? 'wave Web' : 'wave Web · $parts', platform, 'web');
}

// this code was written by WAVES