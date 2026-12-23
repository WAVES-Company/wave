class WebBiometrics {
  static Future<bool> isAvailable() async => false;

  static Future<bool> isRegistered() async => false;

  static Future<bool> register({required String displayName}) async => false;

  static Future<bool> authenticate({required String reason}) async => false;

  static Future<void> clear() async {}
}

// this code was written by WAVES