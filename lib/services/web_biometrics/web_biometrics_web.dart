import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:math';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

class WebBiometrics {
  static const _credKey = 'wave_webauthn_cred';
  static const _rpIdKey = 'wave_webauthn_rpid';

  static Future<bool> isAvailable() async {
    try {
      final pubKey = globalContext.getProperty('PublicKeyCredential'.toJS);
      if (pubKey == null || pubKey.isUndefinedOrNull) return false;
      final result = await (pubKey as JSObject)
          .callMethod<JSPromise>(
            'isUserVerifyingPlatformAuthenticatorAvailable'.toJS,
          )
          .toDart;
      return (result as JSBoolean).toDart;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> isRegistered() async {
    final id = web.window.localStorage.getItem(_credKey);
    return id != null && id.isNotEmpty;
  }

  static Future<bool> register({required String displayName}) async {
    try {
      if (!await isAvailable()) return false;

      final challenge = _randomBytes(32);
      final userId = _randomBytes(16);
      final rpId = web.window.location.hostname;

      final publicKey = <String, Object?>{
        'rp': {'name': 'wave', 'id': rpId},
        'user': {
          'id': userId.toJS,
          'name': displayName,
          'displayName': displayName,
        },
        'challenge': challenge.toJS,
        'pubKeyCredParams': [
          {'type': 'public-key', 'alg': -7},
          {'type': 'public-key', 'alg': -257},
        ],
        'authenticatorSelection': {
          'authenticatorAttachment': 'platform',
          'userVerification': 'required',
          'residentKey': 'preferred',
        },
        'timeout': 60000,
      }.jsify();

      final options = {'publicKey': publicKey}.jsify() as JSObject;
      final credentials = web.window.navigator.credentials;
      final credential =
          await credentials.create(options as web.CredentialCreationOptions).toDart;
      if (credential == null) return false;

      final rawId = (credential as JSObject).getProperty('rawId'.toJS);
      if (rawId == null || rawId.isUndefinedOrNull) return false;
      final bytes = (rawId as JSArrayBuffer).toDart.asUint8List();
      web.window.localStorage.setItem(
        _credKey,
        base64Url.encode(bytes).replaceAll('=', ''),
      );
      web.window.localStorage.setItem(_rpIdKey, rpId);
      return true;
    } catch (e) {
      print('WebBiometrics.register failed: $e');
      return false;
    }
  }

  static Future<bool> authenticate({required String reason}) async {
    try {
      final stored = web.window.localStorage.getItem(_credKey);
      if (stored == null || stored.isEmpty) return false;
      final rpId = web.window.localStorage.getItem(_rpIdKey) ??
          web.window.location.hostname;
      final idBytes = base64Url.decode(
        stored.padRight((stored.length + 3) ~/ 4 * 4, '='),
      );
      final challenge = _randomBytes(32);

      final publicKey = <String, Object?>{
        'challenge': challenge.toJS,
        'rpId': rpId,
        'allowCredentials': [
          {
            'type': 'public-key',
            'id': Uint8List.fromList(idBytes).toJS,
          },
        ],
        'userVerification': 'required',
        'timeout': 60000,
      }.jsify();

      final options = {'publicKey': publicKey}.jsify() as JSObject;
      final credentials = web.window.navigator.credentials;
      final credential =
          await credentials.get(options as web.CredentialRequestOptions).toDart;
      return credential != null;
    } catch (e) {
      print('WebBiometrics.authenticate failed: $e');
      return false;
    }
  }

  static Future<void> clear() async {
    web.window.localStorage.removeItem(_credKey);
    web.window.localStorage.removeItem(_rpIdKey);
  }

  static Uint8List _randomBytes(int length) {
    final rnd = Random.secure();
    return Uint8List.fromList(
      List<int>.generate(length, (_) => rnd.nextInt(256)),
    );
  }
}

// this code was written by WAVES