import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:cryptography/cryptography.dart';
import 'package:wave/storage/model/ai_chat_model.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:wave/storage/model/money_goal_model.dart';
import 'package:wave/storage/model/money_history_goal_model.dart';
import 'package:wave/storage/model/planner_model.dart';
import 'package:wave/storage/model/statistics_model.dart';
import 'package:wave/storage/secure.dart';
import 'package:wave/storage/secure_ai.dart';
import 'package:wave/storage/secure_goals.dart';
import 'package:wave/storage/secure_money_goals.dart';
import 'package:wave/storage/secure_planner.dart';
import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart';
import 'package:wave/storage/secure_statistics.dart';

class CryptoEngine {
  static const _storage = FlutterSecureStorage();
  static const _dekStorageKey = 'ws_1_0_clean_dek';
  static enc.Key? _cachedKey;
  static Future<enc.Key> _getOrLoadKey() async {
    if (_cachedKey != null) return _cachedKey!;
    final base64Key = await _storage.read(key: _dekStorageKey);
    if (base64Key != null) {
      _cachedKey = enc.Key.fromBase64(base64Key);
      return _cachedKey!;
    }
    throw Exception('Encryption key (DEK) not found on the device!');
  }

  static Future<bool> initLocalKey() async {
    try {
      await _getOrLoadKey();
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> saveLocalKey(Uint8List dekBytes) async {
    _cachedKey = enc.Key(dekBytes);
    await _storage.write(key: _dekStorageKey, value: _cachedKey!.base64);
  }

  static Future<Uint8List> deriveMasterKey(String password, String saltBase64) async {
    final saltBytes = base64Decode(saltBase64);
    
    final algorithm = Argon2id(
      memory: 32768,
      iterations: 3,
      parallelism: 2,
      hashLength: 32,
    );

    final secretKey = await algorithm.deriveKeyFromPassword(
      password: password,
      nonce: saltBytes,
    );

    final keyBytes = await secretKey.extractBytes();
    return Uint8List.fromList(keyBytes);
  }

  static Future<Map<String, String>> encryptString(String plainText) async {
    final key = await _getOrLoadKey();
    final textToEncrypt = plainText.isEmpty ? " " : plainText;
    final iv = enc.IV.fromSecureRandom(12); 
    final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.gcm));
    final encrypted = encrypter.encrypt(textToEncrypt, iv: iv);

    return {
      'ciphertext': encrypted.base64,
      'iv': iv.base64,
    };
  }

  static Future<String> decryptString(String ciphertextBase64, String ivBase64) async {
    if (ciphertextBase64.isEmpty || ivBase64.isEmpty) return '';
    final key = await _getOrLoadKey();
    final iv = enc.IV.fromBase64(ivBase64);
    final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.gcm));
    
    final decrypted = encrypter.decrypt64(ciphertextBase64, iv: iv);
    return decrypted == " " ? "" : decrypted;
  }
}

class DataSyncService {
  static final _supabase = Supabase.instance.client;
  static final ValueNotifier<bool> isSyncing = ValueNotifier<bool>(false);
  static bool _pendingSendAll = false;
  static RealtimeChannel? _realtimeChannel;
  static const _tombstoneStorage = FlutterSecureStorage();

  static Future<Set<String>> _getTombstones() async {
    final raw = await _tombstoneStorage.read(key: 'deleted_items_tombstones');
    if (raw == null || raw.isEmpty) return {};
    return Set<String>.from(jsonDecode(raw));
  }

  static Future<void> _addTombstone(String id) async {
    final tombstones = await _getTombstones();
    tombstones.add(id);
    await _tombstoneStorage.write(key: 'deleted_items_tombstones', value: jsonEncode(tombstones.toList()));
  }

  static Future<void> _removeTombstone(String id) async {
    final tombstones = await _getTombstones();
    tombstones.remove(id);
    await _tombstoneStorage.write(key: 'deleted_items_tombstones', value: jsonEncode(tombstones.toList()));
  }

  static Future<bool> _hasInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
  static void startInternetListener() {
    print('The automatic network listener and Realtime have been started.');
    
    _initSyncOnStartup();

    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) async {
      final hasConnection = results.any((result) => result != ConnectivityResult.none);
      
      if (hasConnection) {
        await Future.delayed(const Duration(seconds: 2));
        
        if (await _hasInternet()) {
          if (await CryptoEngine.initLocalKey()) {
            await downloadAllDataFromServer();
            await sendAllDataToServer();
          } else {
            print('Failed to initialize the local key upon network appearance.');
          }
        }
      }
    });

    subscribeToRealtimeUpdates();
  }

  static Future<void> _initSyncOnStartup() async {
    try {
      if (await _hasInternet()) {
        if (await CryptoEngine.initLocalKey()) {
          await downloadAllDataFromServer();
          await sendAllDataToServer();
        }
      }
    } catch (e) {
      print('Error during initial synchronization at startup: $e');
    }
  }

  static void subscribeToRealtimeUpdates() {
    final user = _supabase.auth.currentUser;
    if (user == null || _realtimeChannel != null) return;

    _realtimeChannel = _supabase
        .channel('public:app_sync')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: user.id,
          ),
          callback: (payload) async {
            if (!isSyncing.value && await CryptoEngine.initLocalKey()) {
              await downloadAllDataFromServer();
            }
          },
        )
        .subscribe();
  }

  static Future<void> syncAll() async {
    if (isSyncing.value || !await _hasInternet()) return;
    try {
      // Сначала merge с сервера (без затирания локальных целей), потом заливка локального.
      await downloadAllDataFromServer();
      await sendAllDataToServer();
    } catch (e) {
      print('Two-way synchronization error: $e');
    }
  }

  static Future<void> deleteSubTaskFromGoal(GoalModel goal, String taskId) async {
    await _addTombstone(taskId);
    final tasks = await SecureGoalsStorageService.getGoalTasks(goal.id);
    tasks.removeWhere((t) => t.id == taskId);
    await SecureGoalsStorageService.replaceGoalTasks(goal.id, tasks);
    await uploadSingleRegularGoal(goal);
  }

  static Future<void> deletePlannerTask(String taskId) async {
    await _addTombstone(taskId);
    final tasks = await SecurePlannerStorageService.getTasks();
    tasks.removeWhere((t) => t.id == taskId);
    await SecurePlannerStorageService.replaceAllTasks(tasks);
    await uploadPlannerData();
  }

  static Future<void> uploadSingleRegularGoal(GoalModel goal) async {
    final tombstones = await _getTombstones();
    if (tombstones.contains(goal.id)) return;

    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    try {
      final localUsername = await SecureStorageService.getMail() ?? '';
      final tasks = await SecureGoalsStorageService.getGoalTasks(goal.id);
      final filteredTasks = tasks.where((t) => !tombstones.contains(t.id)).toList();
      final tasksJson = filteredTasks.map((t) => t.toJson()).toList();
      final tasksRawString = jsonEncode(tasksJson);

      final encName = await CryptoEngine.encryptString(goal.name);
      final encTasks = await CryptoEngine.encryptString(tasksRawString);
      final encEmoji = await CryptoEngine.encryptString(goal.emoji);
      final encDate = await CryptoEngine.encryptString(goal.date);
      final encProgress = await CryptoEngine.encryptString(goal.progress.toString());
      final encPinned = await CryptoEngine.encryptString(goal.pinned.toString());

      final goalMap = goal.toSupabaseJson(user.id, localUsername);
      
      goalMap['name'] = encName['ciphertext'];
      goalMap['tasks'] = encTasks['ciphertext'];
      goalMap['emoji'] = encEmoji['ciphertext'];
      goalMap['date'] = encDate['ciphertext'];
      goalMap['progress'] = encProgress['ciphertext'];
      goalMap['pinned'] = encPinned['ciphertext'];
      
      goalMap['iv'] = '${encName['iv']}:${encTasks['iv']}:${encEmoji['iv']}:${encDate['iv']}:${encProgress['iv']}:${encPinned['iv']}'; 
      goalMap['updated_at'] = DateTime.now().toIso8601String();

      await _supabase.from('regular_goals').upsert(goalMap);
      print('goal ${goal.id} successfully loaded.');
    } catch (e) {
      print('Error loading target: $e');
    }
  }

  static Future<void> uploadSingleMoneyGoal(MoneyGoalModel mGoal) async {
    final tombstones = await _getTombstones();
    if (tombstones.contains(mGoal.id)) return;

    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    try {
      final localUsername = await SecureStorageService.getMail() ?? '';
      final history = await SecureMoneyGoalsStorageService.getHistory(mGoal.id);
      final historyJson = history.map((e) => e.toJson()).toList();
      final historyRawString = jsonEncode(historyJson);

      final encCurrent = await CryptoEngine.encryptString(mGoal.currentAmount.toString());
      final encTarget = await CryptoEngine.encryptString(mGoal.targetAmount.toString());
      final encProgress = await CryptoEngine.encryptString(mGoal.progress.toString());
      final encHistory = await CryptoEngine.encryptString(historyRawString);
      final encCurrency = await CryptoEngine.encryptString(mGoal.currency);
      final encTargetDate = await CryptoEngine.encryptString(mGoal.targetDate);
      final encPinned = await CryptoEngine.encryptString(mGoal.pinned.toString());

      final mGoalMap = mGoal.toSupabaseJson(user.id, localUsername, history); 
      
      mGoalMap['current_amount'] = encCurrent['ciphertext'];
      mGoalMap['target_amount'] = encTarget['ciphertext'];
      mGoalMap['progress'] = encProgress['ciphertext'];
      mGoalMap['history'] = encHistory['ciphertext'];
      mGoalMap['currency'] = encCurrency['ciphertext'];
      mGoalMap['target_date'] = encTargetDate['ciphertext'];
      mGoalMap['pinned'] = encPinned['ciphertext'];
      
      mGoalMap['iv'] = '${encCurrent['iv']}:${encTarget['iv']}:${encProgress['iv']}:${encHistory['iv']}:${encCurrency['iv']}:${encTargetDate['iv']}:${encPinned['iv']}';
      mGoalMap['updated_at'] = DateTime.now().toIso8601String();

      await _supabase.from('money_goals').upsert(mGoalMap);
    } catch (e) {
      print('Error loading financial goal: $e');
    }
  }

  /// Отдельная заливка ежедневника — не зависит от isSyncing/sendAll.
  static Future<void> uploadPlannerData() async {
    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    try {
      final tombstones = await _getTombstones();
      final plannerTasks = await SecurePlannerStorageService.getTasks();
      final filtered = plannerTasks.where((t) => !tombstones.contains(t.id)).toList();
      if (filtered.isEmpty) return;

      final localUsername = await SecureStorageService.getMail() ?? '';
      final plannerTasksJson = filtered.map((t) => t.toJson()).toList();
      final encPlannerTasks = await CryptoEngine.encryptString(jsonEncode(plannerTasksJson));

      await _supabase.from('planner_data').upsert({
        'user_id': user.id,
        'username': localUsername,
        'tasks': encPlannerTasks['ciphertext'],
        'iv': encPlannerTasks['iv'],
        'updated_at': DateTime.now().toIso8601String(),
      });
      print('planner_data uploaded (${filtered.length} tasks)');
    } catch (e) {
      print('Error uploading planner: $e');
    }
  }

  static Future<bool> setupCryptoForNewUser(String password) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return false;

    try {
      final secureRandom = enc.IV.fromSecureRandom(16);
      final saltBase64 = secureRandom.base64;
      final randomDek = enc.Key.fromSecureRandom(32);
      final dekBytes = randomDek.bytes;

      final masterKeyBytes = await CryptoEngine.deriveMasterKey(password, saltBase64);
      final masterKey = enc.Key(masterKeyBytes);

      final iv = enc.IV.fromSecureRandom(12);
      final encrypter = enc.Encrypter(enc.AES(masterKey, mode: enc.AESMode.gcm));
      final encryptedDek = encrypter.encryptBytes(dekBytes, iv: iv);

      final encryptedDekPayload = '${iv.base64}:${encryptedDek.base64}';

      await _supabase.from('user_crypto_profiles').insert({
        'user_id': user.id,
        'crypto_salt': saltBase64,
        'encrypted_dek': encryptedDekPayload,
      });

      await CryptoEngine.saveLocalKey(Uint8List.fromList(dekBytes));
      return true;
    } catch (e) {
      print('Encryption configuration error: $e');
      return false;
    }
  }

  static Future<bool> restoreCryptoForExistingUser(String password) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return false;

    try {
      final cryptoResponse = await _supabase
        .from('user_crypto_profiles')
        .select()
        .eq('user_id', user.id)
        .maybeSingle();

      if (cryptoResponse == null) return false;

      final String saltBase64 = cryptoResponse['crypto_salt'];
      final String encryptedDekPayload = cryptoResponse['encrypted_dek'];

      final payloadParts = encryptedDekPayload.split(':');
      if (payloadParts.length != 2) throw Exception('Invalid key packet format');
      
      final ivBase64 = payloadParts[0];
      final ciphertextBase64 = payloadParts[1];

      final masterKeyBytes = await CryptoEngine.deriveMasterKey(password, saltBase64);
      final masterKey = enc.Key(masterKeyBytes);

      final iv = enc.IV.fromBase64(ivBase64);
      final encrypter = enc.Encrypter(enc.AES(masterKey, mode: enc.AESMode.gcm));
      final decryptedDekBytes = encrypter.decryptBytes(enc.Encrypted.fromBase64(ciphertextBase64), iv: iv);

      await CryptoEngine.saveLocalKey(Uint8List.fromList(decryptedDekBytes));
      return true;
    } catch (e) {
      print('Key recovery error: $e');
      return false;
    }
  }

  static Future<bool> changePasswordCryptoAndAuth({
    required String oldPassword,
    required String newPassword,
  }) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return false;

    try {
      final username = await SecureStorageService.getMail();
      if (username == null || username.isEmpty) throw Exception('Username not found');
      final fakeEmail = '$username@mygoalsapp.com';

      await _supabase.auth.signInWithPassword(email: fakeEmail, password: oldPassword);

      final cryptoResponse = await _supabase
          .from('user_crypto_profiles')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (cryptoResponse == null) return false;

      final String saltBase64 = cryptoResponse['crypto_salt'];
      final key = await CryptoEngine._getOrLoadKey();
      final dekBytes = key.bytes;

      final newMasterKeyBytes = await CryptoEngine.deriveMasterKey(newPassword, saltBase64);
      final newMasterKey = enc.Key(newMasterKeyBytes);

      final iv = enc.IV.fromSecureRandom(12);
      final encrypter = enc.Encrypter(enc.AES(newMasterKey, mode: enc.AESMode.gcm));
      final encryptedDek = encrypter.encryptBytes(dekBytes, iv: iv);

      final newEncryptedDekPayload = '${iv.base64}:${encryptedDek.base64}';

      await _supabase.auth.updateUser(UserAttributes(password: newPassword));
      await _supabase.from('user_crypto_profiles').update({
        'encrypted_dek': newEncryptedDekPayload,
      }).eq('user_id', user.id);

      return true;
    } catch (e) {
      print('Password change error: $e');
      return false;
    }
  }

  static Future<bool> isUsernameTaken(String username) async {
    if (!await _hasInternet()) return false;
    final currentUser = _supabase.auth.currentUser;
    if (currentUser == null) return false;

    try {
      final response = await _supabase
          .from('profiles')
          .select('id')
          .eq('username', username)
          .neq('id', currentUser.id)
          .maybeSingle();
      return response != null;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> updateProfileData(String newName, String newUsername) async {
    if (!await _hasInternet()) return false;

    try {
      await _supabase.auth.refreshSession();
      final user = _supabase.auth.currentUser;
      if (user == null) return false;

      final encryptedNameData = await CryptoEngine.encryptString(newName.trim());

      await _supabase.rpc(
        'change_user_login_direct',
        params: {
          'new_username': newUsername.trim(),
          'new_name': '${encryptedNameData['iv']}:${encryptedNameData['ciphertext']}',
        },
      );

      await _supabase.auth.refreshSession();
      await sendAllDataToServer();
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<void> uploadAvatarBytes(Uint8List fileBytes) async {
    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    try {
      final key = await CryptoEngine._getOrLoadKey();
      final iv = enc.IV.fromSecureRandom(12);
      final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.gcm));
      final encryptedBytes = encrypter.encryptBytes(fileBytes, iv: iv).bytes;

      final combinedBytes = BytesBuilder();
      combinedBytes.add(iv.bytes);
      combinedBytes.add(encryptedBytes);

      await _supabase.storage.from('avatars').uploadBinary(
        user.id,
        combinedBytes.toBytes(),
        fileOptions: const FileOptions(upsert: true),
      );
    } catch (e) {
      print('Error uploading avatar bytes: $e');
    }
  }

  static Future<void> uploadAvatar(File avatarFile) async {
    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    try {
      final key = await CryptoEngine._getOrLoadKey();
      final fileBytes = await avatarFile.readAsBytes();
      final iv = enc.IV.fromSecureRandom(12);
      final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.gcm));
      final encryptedBytes = encrypter.encryptBytes(fileBytes, iv: iv).bytes;
      
      final combinedBytes = BytesBuilder();
      combinedBytes.add(iv.bytes);
      combinedBytes.add(encryptedBytes);

      await _supabase.storage.from('avatars').uploadBinary(
        user.id, 
        combinedBytes.toBytes(),
        fileOptions: const FileOptions(upsert: true),
      );
    } catch (e) {
      print('Error uploading avatar: $e');
    }
  }

  static Future<File?> downloadAvatar() async {
    if (!await _hasInternet()) return null;
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    try {
      final List<int> downloadedBytes = await _supabase.storage.from('avatars').download(user.id);
      if (downloadedBytes.length < 12) return null;

      final key = await CryptoEngine._getOrLoadKey();
      final ivBytes = downloadedBytes.sublist(0, 12);
      final ciphertextBytes = downloadedBytes.sublist(12);
      
      final iv = enc.IV(Uint8List.fromList(ivBytes));
      final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.gcm));
      
      final decryptedList = encrypter.decryptBytes(enc.Encrypted(Uint8List.fromList(ciphertextBytes)), iv: iv);
      
      final bytes = Uint8List.fromList(decryptedList);
      await SecureStorageService.saveAvatarBytes(bytes);
      if (kIsWeb) return null;
      final directory = await getApplicationDocumentsDirectory();
      final localFile = File('${directory.path}/avatar.png');
      await localFile.writeAsBytes(bytes);
      return localFile;
    } catch (e) {
      return null;
    }
  }

  static Future<bool> deleteProfileImage(File? localFile) async {
    try {
      if (!await _hasInternet()) return false;
      final user = _supabase.auth.currentUser;
      if (user == null) return false;

      isSyncing.value = true;
      try { await _supabase.auth.refreshSession(); } catch (_) {}

      try {
        await _supabase.storage.from('avatars').remove([user.id]);
      } catch (_) {}

      try {
        await _supabase.from('profiles').update({'avatar_url': null}).eq('id', user.id); 
      } catch (_) {}

      if (localFile != null && await localFile.exists()) {
        await localFile.delete();
      }
      
      await SecureStorageService.deleteLocalAvatar(); 
      return true;
    } catch (e) {
      return false;
    } finally {
      isSyncing.value = false;
    }
  }

  static Future<void> sendAllDataToServer() async {
    if (!await _hasInternet()) return; 
    final user = _supabase.auth.currentUser;
    if (user == null) return;
    if (isSyncing.value) {
      _pendingSendAll = true;
      return;
    }

    isSyncing.value = true;
    final tombstones = await _getTombstones();

    try {
      try { await _supabase.auth.refreshSession(); } catch (_) {}

      final localAvatar = await SecureStorageService.getLocalAvatar();
      if (localAvatar != null) await uploadAvatar(localAvatar);

      final localName = await SecureStorageService.getName() ?? '';
      final localUsername = await SecureStorageService.getMail() ?? '';

      // Не затираем серверный профиль пустыми локальными полями (после logout/clear).
      if (localUsername.isNotEmpty || localName.isNotEmpty) {
        final encryptedNameData = await CryptoEngine.encryptString(localName);
        final profileMap = <String, dynamic>{
          'id': user.id,
          'updated_at': DateTime.now().toIso8601String(),
        };
        if (localUsername.isNotEmpty) {
          profileMap['username'] = localUsername;
        }
        if (localName.isNotEmpty) {
          profileMap['name'] =
              '${encryptedNameData['iv']}:${encryptedNameData['ciphertext']}';
        }
        await _supabase.from('profiles').upsert(profileMap);
      }

      final regularGoals = await SecureGoalsStorageService.getGoals();
      final List<Map<String, dynamic>> regularGoalsData = [];

      for (var goal in regularGoals) {
        if (tombstones.contains(goal.id)) continue; 

        final tasks = await SecureGoalsStorageService.getGoalTasks(goal.id);
        final filteredTasks = tasks.where((t) => !tombstones.contains(t.id)).toList();
        final tasksJson = filteredTasks.map((t) => t.toJson()).toList();
        final tasksRawString = jsonEncode(tasksJson);

        final encName = await CryptoEngine.encryptString(goal.name);
        final encTasks = await CryptoEngine.encryptString(tasksRawString);
        final encEmoji = await CryptoEngine.encryptString(goal.emoji);
        final encDate = await CryptoEngine.encryptString(goal.date);
        final encProgress = await CryptoEngine.encryptString(goal.progress.toString());
        final encPinned = await CryptoEngine.encryptString(goal.pinned.toString());

        final goalMap = goal.toSupabaseJson(user.id, localUsername);
        
        goalMap['name'] = encName['ciphertext'];
        goalMap['tasks'] = encTasks['ciphertext'];
        goalMap['emoji'] = encEmoji['ciphertext'];
        goalMap['date'] = encDate['ciphertext'];
        goalMap['progress'] = encProgress['ciphertext'];
        goalMap['pinned'] = encPinned['ciphertext'];
        
        goalMap['iv'] = '${encName['iv']}:${encTasks['iv']}:${encEmoji['iv']}:${encDate['iv']}:${encProgress['iv']}:${encPinned['iv']}'; 
        goalMap['updated_at'] = DateTime.now().toIso8601String();
        
        regularGoalsData.add(goalMap);
      }

      if (regularGoalsData.isNotEmpty) {
        await _supabase.from('regular_goals').upsert(regularGoalsData);
      }

      final moneyGoals = await SecureMoneyGoalsStorageService.getGoals();
      final List<Map<String, dynamic>> moneyGoalsData = [];

      for (var mGoal in moneyGoals) {
        if (tombstones.contains(mGoal.id)) continue;

        final history = await SecureMoneyGoalsStorageService.getHistory(mGoal.id);
        final historyJson = history.map((e) => e.toJson()).toList();
        final historyRawString = jsonEncode(historyJson);

        final encCurrent = await CryptoEngine.encryptString(mGoal.currentAmount.toString());
        final encTarget = await CryptoEngine.encryptString(mGoal.targetAmount.toString());
        final encProgress = await CryptoEngine.encryptString(mGoal.progress.toString());
        final encHistory = await CryptoEngine.encryptString(historyRawString);
        final encCurrency = await CryptoEngine.encryptString(mGoal.currency);
        final encTargetDate = await CryptoEngine.encryptString(mGoal.targetDate);
        final encPinned = await CryptoEngine.encryptString(mGoal.pinned.toString());

        final mGoalMap = mGoal.toSupabaseJson(user.id, localUsername, history); 
        
        mGoalMap['current_amount'] = encCurrent['ciphertext'];
        mGoalMap['target_amount'] = encTarget['ciphertext'];
        mGoalMap['progress'] = encProgress['ciphertext'];
        mGoalMap['history'] = encHistory['ciphertext'];
        mGoalMap['currency'] = encCurrency['ciphertext'];
        mGoalMap['target_date'] = encTargetDate['ciphertext'];
        mGoalMap['pinned'] = encPinned['ciphertext'];
        
        mGoalMap['iv'] = '${encCurrent['iv']}:${encTarget['iv']}:${encProgress['iv']}:${encHistory['iv']}:${encCurrency['iv']}:${encTargetDate['iv']}:${encPinned['iv']}';
        mGoalMap['updated_at'] = DateTime.now().toIso8601String();
        
        moneyGoalsData.add(mGoalMap);
      }

      if (moneyGoalsData.isNotEmpty) {
        await _supabase.from('money_goals').upsert(moneyGoalsData);
      }

      final plannerTasks = await SecurePlannerStorageService.getTasks();
      final filteredPlannerTasks = plannerTasks.where((t) => !tombstones.contains(t.id)).toList();

      // Пустой локальный планировщик не затирает сервер (типичный случай после clear/logout).
      if (filteredPlannerTasks.isNotEmpty) {
        final plannerTasksJson = filteredPlannerTasks.map((t) => t.toJson()).toList();
        final plannerTasksRawString = jsonEncode(plannerTasksJson);
        final encPlannerTasks = await CryptoEngine.encryptString(plannerTasksRawString);

        await _supabase.from('planner_data').upsert({
          'user_id': user.id,
          'username': localUsername,
          'tasks': encPlannerTasks['ciphertext'],
          'iv': encPlannerTasks['iv'],
          'updated_at': DateTime.now().toIso8601String(),
        });
      }

      final aiSessions = await SecureAiStorageService.getSessions();
      if (aiSessions.isNotEmpty) {
        final aiSessionsJson = aiSessions.map((s) => s.toJson()).toList();
        final aiRawString = jsonEncode(aiSessionsJson);
        final encAiChats = await CryptoEngine.encryptString(aiRawString);

        await _supabase.from('ai_chats_data').upsert({
          'user_id': user.id,
          'username': localUsername,
          'chats': encAiChats['ciphertext'],
          'iv': encAiChats['iv'],
          'updated_at': DateTime.now().toIso8601String(),
        });
      }

      await uploadStatistics();
    } catch (e) {
      print('Sending error: $e');
    } finally {
      isSyncing.value = false;
      if (_pendingSendAll) {
        _pendingSendAll = false;
        await sendAllDataToServer();
      }
    }
  }

  static Future<void> downloadAllDataFromServer() async {
    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    isSyncing.value = true;
    final tombstones = await _getTombstones();

    try {
      final profileResponse = await _supabase.from('profiles').select().eq('id', user.id).maybeSingle();
      if (profileResponse != null) {
        final username = (profileResponse['username'] ?? '').toString();
        if (username.isNotEmpty) {
          await SecureStorageService.saveMail(username);
        }
        final nameField = profileResponse['name'];
        if (nameField != null) {
          try {
            final String raw = nameField.toString();
            final parts = raw.split(':');
            if (parts.length == 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
              final decryptedName = await CryptoEngine.decryptString(parts[1], parts[0]);
              if (decryptedName.isNotEmpty) {
                await SecureStorageService.saveName(decryptedName);
              }
            } else if (raw.isNotEmpty) {
              // Старый plaintext name с регистрации
              await SecureStorageService.saveName(raw);
            }
          } catch (e) {
            print('Profile name decrypt skipped: $e');
          }
        }
      }

      final regularResponse = await _supabase.from('regular_goals').select().eq('user_id', user.id);
      final localGoals = await SecureGoalsStorageService.getGoals();

      if (regularResponse != null) {
        // Как у планировщика: пустой/неполный ответ сервера НЕ затирает локальное.
        // Удаляем локально только tombstone (явное удаление пользователем).
        for (var localGoal in localGoals) {
          if (tombstones.contains(localGoal.id)) {
            await SecureGoalsStorageService.removeGoalLocally(localGoal.id);
          }
        }

        for (var item in regularResponse) {
          final String serverGoalId = item['id'].toString();
          if (tombstones.contains(serverGoalId)) continue;

          List? savedTasksList;
          if (item['iv'] != null) {
            final ivParts = (item['iv'] as String).split(':');
            
            if (ivParts.length == 6) {
              final decName = await CryptoEngine.decryptString(item['name'], ivParts[0]);
              final decTasksRaw = await CryptoEngine.decryptString(item['tasks'], ivParts[1]);
              final decEmoji = await CryptoEngine.decryptString(item['emoji'] ?? '', ivParts[2]);
              final decDate = await CryptoEngine.decryptString(item['date'] ?? '', ivParts[3]);
              final decProgress = await CryptoEngine.decryptString(item['progress'] ?? '0.0', ivParts[4]);
              final decPinned = await CryptoEngine.decryptString(item['pinned'] ?? 'false', ivParts[5]);

              item['name'] = decName;
              savedTasksList = jsonDecode(decTasksRaw) as List?;
              item['tasks'] = savedTasksList;
              item['emoji'] = decEmoji;
              item['date'] = decDate;
              item['progress'] = double.tryParse(decProgress) ?? 0.0;
              item['pinned'] = decPinned == 'true';
            } 
            else if (ivParts.length == 2) {
              final decName = await CryptoEngine.decryptString(item['name'], ivParts[0]);
              final decTasksRaw = await CryptoEngine.decryptString(item['tasks'], ivParts[1]);
              item['name'] = decName;
              savedTasksList = jsonDecode(decTasksRaw) as List?;
              item['tasks'] = savedTasksList;
              item['emoji'] = '';
              item['date'] = '';
              item['progress'] = 0.0;
              item['pinned'] = false;
            }
          }

          final goal = GoalModel.fromJson(item);
          await SecureGoalsStorageService.saveGoal(goal);
          if (savedTasksList != null) {
            final List<TaskModel> parsedTasks = [];
            for (var taskJson in savedTasksList) {
              try {
                final task = TaskModel.fromJson(taskJson);
                if (!tombstones.contains(task.id)) {
                  parsedTasks.add(task);
                }
              } catch (e) {
                print('TaskModel parsing error: $e');
              }
            }
            await SecureGoalsStorageService.replaceGoalTasks(goal.id, parsedTasks);
          }
        }
      }

      final moneyResponse = await _supabase.from('money_goals').select().eq('user_id', user.id);
      final localMoneyGoals = await SecureMoneyGoalsStorageService.getGoals();

      if (moneyResponse != null) {
        for (var localMGoal in localMoneyGoals) {
          if (tombstones.contains(localMGoal.id)) {
            await SecureMoneyGoalsStorageService.removeGoalLocally(localMGoal.id);
          }
        }

        for (var item in moneyResponse) {
          final String serverMGoalId = item['id'].toString();
          if (tombstones.contains(serverMGoalId)) continue;

          List? fetchedHistoryList;
          if (item['iv'] != null) {
            final ivParts = (item['iv'] as String).split(':');
            
            if (ivParts.length == 7) {
              final decCurrent = await CryptoEngine.decryptString(item['current_amount'], ivParts[0]);
              final decTarget = await CryptoEngine.decryptString(item['target_amount'], ivParts[1]);
              final decProgress = await CryptoEngine.decryptString(item['progress'], ivParts[2]);
              final decHistoryRaw = await CryptoEngine.decryptString(item['history'], ivParts[3]);
              final decCurrency = await CryptoEngine.decryptString(item['currency'] ?? '', ivParts[4]);
              final decTargetDate = await CryptoEngine.decryptString(item['target_date'] ?? '', ivParts[5]);
              final decPinned = await CryptoEngine.decryptString(item['pinned'] ?? 'false', ivParts[6]);

              item['current_amount'] = double.tryParse(decCurrent) ?? 0.0;
              item['target_amount'] = double.tryParse(decTarget) ?? 0.0;
              item['progress'] = double.tryParse(decProgress) ?? 0.0;
              
              fetchedHistoryList = jsonDecode(decHistoryRaw) as List?;
              item['history'] = fetchedHistoryList;
              item['currency'] = decCurrency;
              item['target_date'] = decTargetDate;
              item['pinned'] = decPinned == 'true';
            } 
            else if (ivParts.length == 4) {
              final decCurrent = await CryptoEngine.decryptString(item['current_amount'], ivParts[0]);
              final decTarget = await CryptoEngine.decryptString(item['target_amount'], ivParts[1]);
              final decProgress = await CryptoEngine.decryptString(item['progress'], ivParts[2]);
              final decHistoryRaw = await CryptoEngine.decryptString(item['history'], ivParts[3]);

              item['current_amount'] = double.tryParse(decCurrent) ?? 0.0;
              item['target_amount'] = double.tryParse(decTarget) ?? 0.0;
              item['progress'] = double.tryParse(decProgress) ?? 0.0;
              
              fetchedHistoryList = jsonDecode(decHistoryRaw) as List?;
              item['history'] = fetchedHistoryList;
              item['currency'] = '';
              item['target_date'] = '';
              item['pinned'] = false;
            }
          }

          final mGoal = MoneyGoalModel.fromJson(item);
          await SecureMoneyGoalsStorageService.saveGoal(mGoal);
          if (fetchedHistoryList != null) {
            final fetchedHistory = fetchedHistoryList.map((e) => MoneyHistoryEntry.fromJson(e)).toList();

            await const FlutterSecureStorage().write(
              key: 'money_history_${mGoal.id}', 
              value: jsonEncode(fetchedHistory.map((e) => e.toJson()).toList()),
            );
          }
        }
      }

      final plannerResponse = await _supabase
          .from('planner_data')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (plannerResponse != null &&
          plannerResponse['tasks'] != null &&
          plannerResponse['iv'] != null) {
        final decPlannerRaw = await CryptoEngine.decryptString(
          plannerResponse['tasks'],
          plannerResponse['iv'],
        );

        if (decPlannerRaw.trim().isNotEmpty) {
          final List decodedPlannerList = jsonDecode(decPlannerRaw);
          final List<PlannerTask> restoredTasks = [];

          for (var e in decodedPlannerList) {
            try {
              final task = PlannerTask.fromJson(e);
              if (!tombstones.contains(task.id)) {
                restoredTasks.add(task);
              }
            } catch (_) {}
          }

          await SecurePlannerStorageService.replaceAllTasks(restoredTasks);
        }
      }

      final aiResponse = await _supabase
          .from('ai_chats_data')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (aiResponse != null &&
          aiResponse['chats'] != null &&
          aiResponse['iv'] != null) {
        final decAiRaw = await CryptoEngine.decryptString(
          aiResponse['chats'],
          aiResponse['iv'],
        );

        if (decAiRaw.trim().isNotEmpty) {
          final List decodedAiList = jsonDecode(decAiRaw);
          final restoredSessions = decodedAiList
              .map((e) => AiHistorySession.fromJson(e))
              .toList();

          if (restoredSessions.isNotEmpty) {
            await SecureAiStorageService.replaceAllSessions(restoredSessions);
          }
        }
      }

      await downloadAvatar();
      await downloadStatisticsFromServer();
    } catch (e) {
      print('Decryption error: $e');
    } finally {
      isSyncing.value = false;
      // Только отложенная заливка (не каждый раз — иначе цикл с realtime).
      if (_pendingSendAll) {
        _pendingSendAll = false;
        await sendAllDataToServer();
      }
    }
  }

  static Future<void> deleteRegularGoalFromServer(String goalId) async {
    await _addTombstone(goalId);
    await SecureGoalsStorageService.removeGoalLocally(goalId);

    if (await _hasInternet()) {
      try {
        await _supabase.from('regular_goals').delete().eq('id', goalId);
        await _removeTombstone(goalId);
      } catch (e) {
        print('Failed to remove the target from the server: $e');
      }
    }
  }

  static Future<void> deleteMoneyGoalFromServer(String goalId) async {
    await _addTombstone(goalId);
    await SecureMoneyGoalsStorageService.removeGoalLocally(goalId);

    if (await _hasInternet()) {
      try {
        await _supabase.from('money_goals').delete().eq('id', goalId);
        await _removeTombstone(goalId);
      } catch (e) {
        print('Failed to delete the financial goal from the server: $e');
      }
    }
  }

  static Future<void> uploadStatistics() async {
    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    try {
      final localUsername = await SecureStorageService.getMail() ?? '';
      final stats = await SecureStatisticsStorageService.getStats();
      final statsMap = stats.toJson();

      if (statsMap.isNotEmpty) {
        final statsRawString = jsonEncode(statsMap);
        final encStats = await CryptoEngine.encryptString(statsRawString);

        await _supabase.from('user_statistics').upsert({
          'user_id': user.id,
          'username': localUsername,
          'stats': encStats['ciphertext'],
          'iv': encStats['iv'],
          'updated_at': DateTime.now().toIso8601String(),
        });
      }
    } catch (e) {
      print('Failed to load statistics: $e');
    }
  }

  static Future<void> downloadStatisticsFromServer() async {
    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    try {
      final response = await _supabase
          .from('user_statistics')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (response != null && response['stats'] != null && response['iv'] != null) {
        final decRaw = await CryptoEngine.decryptString(
          response['stats'],
          response['iv'],
        );

        if (decRaw.trim().isNotEmpty) {
          final Map<String, dynamic> decodedJson = jsonDecode(decRaw);
          if (decodedJson.isNotEmpty) {
            final serverStats = StatisticsModel.fromJson(decodedJson);
            final localStats = await SecureStatisticsStorageService.getStats();

            StatisticsModel finalStats;
            
            if (serverStats.lastCompletedDay == null) {
              finalStats = localStats;
            } else if (localStats.lastCompletedDay == null) {
              finalStats = serverStats;
            } else if (serverStats.lastCompletedDay!.isAfter(localStats.lastCompletedDay!)) {
              finalStats = serverStats;
            } else if (localStats.lastCompletedDay!.isAfter(serverStats.lastCompletedDay!)) {
              finalStats = localStats;
            } else {
              finalStats = StatisticsModel(
                streakDays: serverStats.streakDays > localStats.streakDays 
                    ? serverStats.streakDays 
                    : localStats.streakDays,
                lastCompletedDay: localStats.lastCompletedDay,
              );
            }

            await SecureStatisticsStorageService.saveStats(finalStats);
          }
        }
      }
    } catch (e) {
      print('Failed to download statistics: $e');
    }
  }
}

// this code was written by maksy