import 'dart:io' show Platform;

class DeviceDescriptor {
  final String name;
  final String platform;
  final String client;
  const DeviceDescriptor(this.name, this.platform, this.client);
}

DeviceDescriptor describeDevice() {
  String platform = 'other';
  String label = '';
  try {
    if (Platform.isAndroid) {
      platform = 'android';
      label = 'Android';
    } else if (Platform.isIOS) {
      platform = 'ios';
      label = 'iOS';
    } else if (Platform.isMacOS) {
      platform = 'macos';
      label = 'macOS';
    } else if (Platform.isWindows) {
      platform = 'windows';
      label = 'Windows';
    } else if (Platform.isLinux) {
      platform = 'linux';
      label = 'Linux';
    }
  } catch (_) {}
  return DeviceDescriptor(label.isEmpty ? 'wave' : 'wave · $label', platform, 'app');
}

// this code was written by WAVES