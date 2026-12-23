import 'dart:convert';
import 'dart:typed_data';
import 'package:cryptography/cryptography.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CryptoEngine {
  static const versionLabel = 'ws1.1';
  static const _aadData = 'ws1.1|data';
  static const _aadDek = 'ws1.1|dek';

  static const _storage = FlutterSecureStorage();
  static const _dekKeyV11 = 'ws_1_1_clean_dek';
  static const _dekKeyV10 = 'ws_1_0_clean_dek';

  static final AesGcm _aes = AesGcm.with256bits();

  static SecretKey? _cachedSecretKey;
  static Uint8List? _cachedDekBytes;

  static Argon2id get _argonV10 => Argon2id(
        memory: 32768,
        iterations: 3,
        parallelism: 2,
        hashLength: 32,
      );

  static Argon2id get _argonV11 => Argon2id(
        memory: 65536,
        iterations: 4,
        parallelism: 2,
        hashLength: 32,
      );

  static Future<Uint8List> _loadDekBytes() async {
    if (_cachedDekBytes != null) return _cachedDekBytes!;

    String? b64 = await _storage.read(key: _dekKeyV11);
    b64 ??= await _storage.read(key: _dekKeyV10);
    if (b64 == null) {
      throw Exception('Key not found on device!');
    }
    final bytes = base64Decode(b64);
    _cachedDekBytes = Uint8List.fromList(bytes);
    _cachedSecretKey = SecretKey(_cachedDekBytes!);
    if (await _storage.read(key: _dekKeyV11) == null) {
      await _storage.write(key: _dekKeyV11, value: b64);
    }
    return _cachedDekBytes!;
  }

  static Future<SecretKey> _getSecretKey() async {
    if (_cachedSecretKey != null) return _cachedSecretKey!;
    await _loadDekBytes();
    return _cachedSecretKey!;
  }

  static Future<Uint8List> getDekBytes() async =>
      Uint8List.fromList(await _loadDekBytes());

  static Future<bool> initLocalKey() async {
    try {
      await _loadDekBytes();
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> ensureLocalKey() async {
    if (await initLocalKey()) return;
    final key = await AesGcm.with256bits().newSecretKey();
    final extracted = Uint8List.fromList(await key.extractBytes());
    await saveLocalKey(extracted);
  }

  static void forgetLocalKey() {
    _cachedSecretKey = null;
    _cachedDekBytes = null;
  }

  static Future<void> saveLocalKey(Uint8List dekBytes) async {
    if (dekBytes.length != 32) {
      throw ArgumentError('DEK must be 32 bytes');
    }
    _cachedDekBytes = Uint8List.fromList(dekBytes);
    _cachedSecretKey = SecretKey(_cachedDekBytes!);
    final b64 = base64Encode(_cachedDekBytes!);
    await _storage.write(key: _dekKeyV11, value: b64);
    await _storage.write(key: _dekKeyV10, value: b64);
  }

  static Future<Uint8List> deriveMasterKey(
    String password,
    String saltBase64, {
    bool v11 = false,
  }) async {
    final saltBytes = base64Decode(saltBase64);
    final algorithm = v11 ? _argonV11 : _argonV10;
    final secretKey = await algorithm.deriveKeyFromPassword(
      password: password,
      nonce: saltBytes,
    );
    return Uint8List.fromList(await secretKey.extractBytes());
  }

  static Future<Map<String, String>> encryptString(
    String plainText, {
    String aad = _aadData,
  }) async {
    final key = await _getSecretKey();
    final textToEncrypt = plainText.isEmpty ? ' ' : plainText;
    final nonce = _aes.newNonce();
    final box = await _aes.encrypt(
      utf8.encode(textToEncrypt),
      secretKey: key,
      nonce: nonce,
      aad: utf8.encode(aad),
    );
    final combined = Uint8List.fromList([
      ...box.cipherText,
      ...box.mac.bytes,
    ]);
    return {
      'ciphertext': base64Encode(combined),
      'iv': 'w11:${base64Encode(nonce)}',
    };
  }
  static Future<List<Map<String, String>>> encryptMany(
    List<String> plains, {
    String aad = _aadData,
  }) async {
    final key = await _getSecretKey();
    final aadBytes = utf8.encode(aad);
    return Future.wait(plains.map((plain) async {
      final textToEncrypt = plain.isEmpty ? ' ' : plain;
      final nonce = _aes.newNonce();
      final box = await _aes.encrypt(
        utf8.encode(textToEncrypt),
        secretKey: key,
        nonce: nonce,
        aad: aadBytes,
      );
      final combined = Uint8List.fromList([
        ...box.cipherText,
        ...box.mac.bytes,
      ]);
      return {
        'ciphertext': base64Encode(combined),
        'iv': 'w11:${base64Encode(nonce)}',
      };
    }));
  }

  static Future<String> decryptString(
    String ciphertextBase64,
    String ivBase64, {
    String aad = _aadData,
  }) async {
    if (ciphertextBase64.isEmpty || ivBase64.isEmpty) return '';

    if (ivBase64.startsWith('w11:')) {
      final nonceB64 = ivBase64.substring(4);
      final key = await _getSecretKey();
      final combined = base64Decode(ciphertextBase64);
      if (combined.length < 16) return '';
      final cipherText = combined.sublist(0, combined.length - 16);
      final macBytes = combined.sublist(combined.length - 16);
      final clear = await _aes.decrypt(
        SecretBox(
          cipherText,
          nonce: base64Decode(nonceB64),
          mac: Mac(macBytes),
        ),
        secretKey: key,
        aad: utf8.encode(aad),
      );
      final text = utf8.decode(clear);
      return text == ' ' ? '' : text;
    }

    final dek = await _loadDekBytes();
    final legacyKey = enc.Key(dek);
    final iv = enc.IV.fromBase64(ivBase64);
    final encrypter = enc.Encrypter(enc.AES(legacyKey, mode: enc.AESMode.gcm));
    final decrypted = encrypter.decrypt64(ciphertextBase64, iv: iv);
    return decrypted == ' ' ? '' : decrypted;
  }

  static Future<Uint8List> encryptBytes(Uint8List clear) async {
    final key = await _getSecretKey();
    final nonce = _aes.newNonce();
    final box = await _aes.encrypt(
      clear,
      secretKey: key,
      nonce: nonce,
      aad: utf8.encode('ws1.1|bytes'),
    );
    return Uint8List.fromList([
      0x11,
      ...nonce,
      ...box.cipherText,
      ...box.mac.bytes,
    ]);
  }

  static Future<Uint8List> decryptBytes(Uint8List blob) async {
    final key = await _getSecretKey();

    if (blob.isNotEmpty && blob[0] == 0x11 && blob.length > 1 + 12 + 16) {
      final nonce = blob.sublist(1, 13);
      final rest = blob.sublist(13);
      final cipherText = rest.sublist(0, rest.length - 16);
      final macBytes = rest.sublist(rest.length - 16);
      final clear = await _aes.decrypt(
        SecretBox(cipherText, nonce: nonce, mac: Mac(macBytes)),
        secretKey: key,
        aad: utf8.encode('ws1.1|bytes'),
      );
      return Uint8List.fromList(clear);
    }

    if (blob.length < 12 + 16) {
      throw StateError('avatar blob too short');
    }
    final ivBytes = blob.sublist(0, 12);
    final ciphertextBytes = blob.sublist(12);

    try {
      final ct = ciphertextBytes.sublist(0, ciphertextBytes.length - 16);
      final mac = ciphertextBytes.sublist(ciphertextBytes.length - 16);
      final clear = await _aes.decrypt(
        SecretBox(ct, nonce: ivBytes, mac: Mac(mac)),
        secretKey: key,
      );
      return Uint8List.fromList(clear);
    } catch (_) {
      final dek = await _loadDekBytes();
      final legacyKey = enc.Key(dek);
      final iv = enc.IV(Uint8List.fromList(ivBytes));
      final encrypter =
          enc.Encrypter(enc.AES(legacyKey, mode: enc.AESMode.gcm));
      final decrypted = encrypter.decryptBytes(
        enc.Encrypted(Uint8List.fromList(ciphertextBytes)),
        iv: iv,
      );
      return Uint8List.fromList(decrypted);
    }
  }

  static Future<String> wrapDekWithPassword({
    required Uint8List dekBytes,
    required String password,
    required String saltBase64,
  }) async {
    final master = await deriveMasterKey(password, saltBase64, v11: true);
    final masterKey = SecretKey(master);
    final nonce = _aes.newNonce();
    final box = await _aes.encrypt(
      dekBytes,
      secretKey: masterKey,
      nonce: nonce,
      aad: utf8.encode(_aadDek),
    );
    final ct = base64Encode([...box.cipherText, ...box.mac.bytes]);
    return 'w11:${base64Encode(nonce)}:$ct';
  }

  static Future<Uint8List> unwrapDekWithPassword({
    required String encryptedDekPayload,
    required String password,
    required String saltBase64,
  }) async {
    final parts = encryptedDekPayload.split(':');

    if (parts.length == 3 && parts[0] == 'w11') {
      final master = await deriveMasterKey(password, saltBase64, v11: true);
      final combined = base64Decode(parts[2]);
      final ct = combined.sublist(0, combined.length - 16);
      final mac = combined.sublist(combined.length - 16);
      final clear = await _aes.decrypt(
        SecretBox(
          ct,
          nonce: base64Decode(parts[1]),
          mac: Mac(mac),
        ),
        secretKey: SecretKey(master),
        aad: utf8.encode(_aadDek),
      );
      return Uint8List.fromList(clear);
    }

    if (parts.length != 2) {
      throw Exception('Invalid key package format');
    }

    final master = await deriveMasterKey(password, saltBase64, v11: false);
    final masterKey = enc.Key(master);
    final iv = enc.IV.fromBase64(parts[0]);
    final encrypter =
        enc.Encrypter(enc.AES(masterKey, mode: enc.AESMode.gcm));
    final dek = encrypter.decryptBytes(
      enc.Encrypted.fromBase64(parts[1]),
      iv: iv,
    );
    return Uint8List.fromList(dek);
  }

  static bool isW11DekPayload(String payload) =>
      payload.startsWith('w11:') && payload.split(':').length == 3;
}

// this code was written by WAVES