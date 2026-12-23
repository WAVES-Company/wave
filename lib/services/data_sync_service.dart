import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:cryptography/cryptography.dart';
import 'package:wave/storage/model/ai_chat_model.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:wave/storage/model/money_goal_model.dart';
import 'package:wave/storage/model/money_history_goal_model.dart';
import 'package:wave/storage/model/planner_model.dart';
import 'package:wave/storage/model/statistics_model.dart';
import 'package:wave/storage/local_data_bus.dart';
import 'package:wave/storage/secure.dart';
import 'package:wave/storage/secure_ai.dart';
import 'package:wave/storage/secure_goals.dart';
import 'package:wave/storage/secure_money_goals.dart';
import 'package:wave/storage/secure_planner.dart';
import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart';
import 'package:wave/storage/secure_statistics.dart';
import 'package:wave/storage/secure_year_wrap.dart';
import 'package:wave/storage/secure_wave_agent.dart';
import 'package:wave/services/crypto_engine.dart';

export 'package:wave/services/crypto_engine.dart' show CryptoEngine;

class DataSyncService {
  static final _supabase = Supabase.instance.client;
  static final ValueNotifier<bool> isSyncing = ValueNotifier<bool>(false);
  static RealtimeChannel? _realtimeChannel;
  static const _tombstoneStorage = FlutterSecureStorage();
  static bool _syncQueued = false;

  static Timer? _sendAllDebounce;
  static Timer? _statsUploadDebounce;

  static void scheduleSendAllDataToServer({
    Duration delay = const Duration(milliseconds: 2500),
  }) {
    _sendAllDebounce?.cancel();
    _sendAllDebounce = Timer(delay, () {
      unawaited(sendAllDataToServer());
    });
  }
  static void scheduleUploadStatistics({
    Duration delay = const Duration(seconds: 30),
  }) {
    _statsUploadDebounce?.cancel();
    _statsUploadDebounce = Timer(delay, () {
      unawaited(uploadStatistics());
    });
  }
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

  static const _syncedGoalsKey = 'synced_goal_ids';

  static Future<Set<String>> _getSyncedGoalIds() async {
    final raw = await _tombstoneStorage.read(key: _syncedGoalsKey);
    if (raw == null || raw.isEmpty) return {};
    return Set<String>.from(jsonDecode(raw));
  }

  static Future<void> _markGoalsSynced(Iterable<String> ids) async {
    if (ids.isEmpty) return;
    final synced = await _getSyncedGoalIds();
    synced.addAll(ids);
    await _tombstoneStorage.write(key: _syncedGoalsKey, value: jsonEncode(synced.toList()));
  }

  static Future<void> _unmarkGoalSynced(String id) async {
    final synced = await _getSyncedGoalIds();
    if (!synced.remove(id)) return;
    await _tombstoneStorage.write(key: _syncedGoalsKey, value: jsonEncode(synced.toList()));
  }

  static Future<bool> _hasInternet() async {
    if (kIsWeb) return true;
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static List<String> _splitIvBundle(String raw) {
    final s = raw.trim();
    if (s.isEmpty) return const [];
    if (s.contains('|')) {
      return s.split('|').where((e) => e.isNotEmpty).toList();
    }
    final parts = <String>[];
    final tokens = s.split(':');
    for (var i = 0; i < tokens.length; i++) {
      if (tokens[i] == 'w11' && i + 1 < tokens.length) {
        parts.add('w11:${tokens[i + 1]}');
        i++;
      } else if (tokens[i].isNotEmpty) {
        parts.add(tokens[i]);
      }
    }
    return parts;
  }

  static String _joinIvBundle(Iterable<String> ivs) => ivs.join('|');
  static Future<void> syncUpThenDown() async {
    if (isSyncing.value) {
      _syncQueued = true;
      return;
    }
    if (!await _hasInternet()) return;
    if (!await CryptoEngine.initLocalKey()) {
      print('syncUpThenDown: no local DEK, skip');
      return;
    }

    isSyncing.value = true;
    try {
      do {
        _syncQueued = false;
        await _sendAllDataToServerUnlocked();
        await _downloadAllDataFromServerUnlocked();
      } while (_syncQueued);
    } catch (e) {
      print('Error in syncUpThenDown: $e');
    } finally {
      isSyncing.value = false;
    }
  }

  static bool _internetListenerStarted = false;

  static void startInternetListener({bool syncNow = true}) {
    if (_internetListenerStarted) {
      if (syncNow) unawaited(_initSyncOnStartup());
      return;
    }
    _internetListenerStarted = true;
    print('Auto-sync listener started');

    if (syncNow) {
      unawaited(_initSyncOnStartup());
    }

    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) async {
      final hasConnection = results.any((result) => result != ConnectivityResult.none);
      
      if (hasConnection) {
        await Future.delayed(const Duration(seconds: 2));
        await syncUpThenDown();
      }
    });

    subscribeToRealtimeUpdates();
  }

  static Future<void> _initSyncOnStartup() async {
    try {
      await syncUpThenDown();
    } catch (e) {
      print('Error during initial sync on startup: $e');
    }
  }
  static void subscribeToRealtimeUpdates() {
    final user = _supabase.auth.currentUser;
    if (user == null) return;
    if (_realtimeChannel != null) return;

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
            } else {
              _syncQueued = true;
            }
          },
        )
        .subscribe();
  }

  static Future<void> stopRealtimeUpdates() async {
    final channel = _realtimeChannel;
    _realtimeChannel = null;
    if (channel != null) {
      try {
        await _supabase.removeChannel(channel);
      } catch (_) {}
    }
  }

  static Future<void> syncAll() async {
    await syncUpThenDown();
  }

  static Future<void> bindGuestDataAfterSignUp() async {
    await sendAllDataToServer();
    subscribeToRealtimeUpdates();
  }

  static Future<bool> mergeGuestDataAfterLogin(
    Future<bool> Function() restoreAccountKey,
  ) async {
    final snap = await _snapshotLocalData();
    final ok = await restoreAccountKey();
    if (!ok) return false;
    for (var i = 0; i < 60 && isSyncing.value; i++) {
      await Future.delayed(const Duration(milliseconds: 250));
    }
    await downloadAllDataFromServer();
    await _mergeSnapshotIntoLocal(snap);
    await sendAllDataToServer();
    subscribeToRealtimeUpdates();
    return true;
  }

  static Future<_LocalDataSnapshot> _snapshotLocalData() async {
    final goals = await SecureGoalsStorageService.getGoals();
    final goalTasks = <String, List<TaskModel>>{};
    for (final g in goals) {
      goalTasks[g.id] = await SecureGoalsStorageService.getGoalTasks(g.id);
    }

    final moneyGoals = await SecureMoneyGoalsStorageService.getGoals();
    final moneyHistory = <String, List<MoneyHistoryEntry>>{};
    for (final g in moneyGoals) {
      moneyHistory[g.id] = await SecureMoneyGoalsStorageService.getHistory(g.id);
    }

    return _LocalDataSnapshot(
      goals: goals,
      goalTasks: goalTasks,
      moneyGoals: moneyGoals,
      moneyHistory: moneyHistory,
      planner: await SecurePlannerStorageService.getTasks(),
      aiSessions: await SecureAiStorageService.getSessions(),
      name: await SecureStorageService.getName(),
      avatarBytes: await SecureStorageService.getAvatarBytes(),
    );
  }

  static Future<void> _mergeSnapshotIntoLocal(_LocalDataSnapshot snap) async {
    final serverGoals = await SecureGoalsStorageService.getGoals();
    final serverGoalIds = serverGoals.map((g) => g.id).toSet();

    for (final g in snap.goals) {
      final localTasks = snap.goalTasks[g.id] ?? const <TaskModel>[];
      if (!serverGoalIds.contains(g.id)) {
        await SecureGoalsStorageService.saveGoalLocally(g);
        await SecureGoalsStorageService.replaceGoalTasks(g.id, localTasks);
        continue;
      }
      final serverTasks = await SecureGoalsStorageService.getGoalTasks(g.id);
      final merged = <String, TaskModel>{
        for (final t in serverTasks) t.id: t,
      };
      for (final t in localTasks) {
        merged.putIfAbsent(t.id, () => t);
      }
      await SecureGoalsStorageService.replaceGoalTasks(g.id, merged.values.toList());
    }

    final serverMoney = await SecureMoneyGoalsStorageService.getGoals();
    final serverMoneyIds = serverMoney.map((g) => g.id).toSet();
    for (final g in snap.moneyGoals) {
      final hist = snap.moneyHistory[g.id] ?? const <MoneyHistoryEntry>[];
      if (!serverMoneyIds.contains(g.id)) {
        await SecureMoneyGoalsStorageService.saveGoalLocally(g);
        if (hist.isNotEmpty) {
          await const FlutterSecureStorage().write(
            key: 'money_history_${g.id}',
            value: jsonEncode(hist.map((e) => e.toJson()).toList()),
          );
        }
        continue;
      }
      final serverHist = await SecureMoneyGoalsStorageService.getHistory(g.id);
      String histKey(MoneyHistoryEntry e) =>
          '${e.amount}|${e.isAdding}|${e.date.toIso8601String()}|${e.currency}';
      final mergedHist = <String, MoneyHistoryEntry>{
        for (final e in serverHist) histKey(e): e,
      };
      for (final e in hist) {
        mergedHist.putIfAbsent(histKey(e), () => e);
      }
      final mergedList = mergedHist.values.toList()
        ..sort((a, b) => b.date.compareTo(a.date));
      await const FlutterSecureStorage().write(
        key: 'money_history_${g.id}',
        value: jsonEncode(mergedList.take(5).map((e) => e.toJson()).toList()),
      );
    }

    final serverPlanner = await SecurePlannerStorageService.getTasks();
    final plannerMerged = <String, PlannerTask>{
      for (final t in serverPlanner) t.id: t,
    };
    for (final t in snap.planner) {
      plannerMerged.putIfAbsent(t.id, () => t);
    }
    await SecurePlannerStorageService.replaceAllTasks(plannerMerged.values.toList());

    await SecureAiStorageService.mergeServerSessions(snap.aiSessions);

    final serverName = await SecureStorageService.getName();
    if ((serverName == null || serverName.trim().isEmpty) &&
        snap.name != null &&
        snap.name!.trim().isNotEmpty) {
      await SecureStorageService.saveName(snap.name!);
    }

    final serverAvatar = await SecureStorageService.getAvatarBytes();
    if (serverAvatar == null && snap.avatarBytes != null) {
      await SecureStorageService.saveAvatarBytes(snap.avatarBytes!);
    }
  }

  static Future<void> deleteSubTaskFromGoal(GoalModel goal, String taskId) async {
    await _addTombstone(taskId);
    final tasks = await SecureGoalsStorageService.getGoalTasks(goal.id);
    tasks.removeWhere((t) => t.id == taskId);
    await SecureGoalsStorageService.replaceGoalTasks(goal.id, tasks);
    await uploadSingleRegularGoal(goal);
  }

  static Future<void> moveGoalTask({
    required String fromGoalId,
    required String toGoalId,
    required TaskModel task,
  }) async {
    if (fromGoalId == toGoalId) {
      await SecureGoalsStorageService.updateGoalTask(toGoalId, task);
      final goals = await SecureGoalsStorageService.getGoals();
      final g = goals.where((e) => e.id == toGoalId);
      if (g.isNotEmpty) await uploadSingleRegularGoal(g.first);
      return;
    }

    await SecureGoalsStorageService.deleteGoalTask(fromGoalId, task.id);
    await SecureGoalsStorageService.saveGoalTask(toGoalId, task);

    final goals = await SecureGoalsStorageService.getGoals();
    GoalModel? from;
    GoalModel? to;
    for (final g in goals) {
      if (g.id == fromGoalId) from = g;
      if (g.id == toGoalId) to = g;
    }
    if (from != null) await uploadSingleRegularGoal(from);
    if (to != null) await uploadSingleRegularGoal(to);
  }

  static Future<void> deletePlannerTask(String taskId) async {
    await _addTombstone(taskId);
    final tasks = await SecurePlannerStorageService.getTasks();
    tasks.removeWhere((t) => t.id == taskId);
    await SecurePlannerStorageService.replaceAllTasks(tasks);
    await sendAllDataToServer();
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

      final enc = await CryptoEngine.encryptMany([
        goal.name,
        tasksRawString,
        goal.emoji,
        goal.date,
        goal.progress.toString(),
        goal.pinned.toString(),
      ]);
      final encName = enc[0];
      final encTasks = enc[1];
      final encEmoji = enc[2];
      final encDate = enc[3];
      final encProgress = enc[4];
      final encPinned = enc[5];

      final goalMap = goal.toSupabaseJson(user.id, localUsername);
      
      goalMap['name'] = encName['ciphertext'];
      goalMap['tasks'] = encTasks['ciphertext'];
      goalMap['emoji'] = encEmoji['ciphertext'];
      goalMap['date'] = encDate['ciphertext'];
      goalMap['progress'] = encProgress['ciphertext'];
      goalMap['pinned'] = encPinned['ciphertext'];
      
      goalMap['iv'] = _joinIvBundle([
        encName['iv']!,
        encTasks['iv']!,
        encEmoji['iv']!,
        encDate['iv']!,
        encProgress['iv']!,
        encPinned['iv']!,
      ]);
      goalMap['updated_at'] = DateTime.now().toIso8601String();

      await _supabase.from('regular_goals').upsert(goalMap);
      await _markGoalsSynced([goal.id]);
      print('goal uploaded successfully.');
    } catch (e) {
      print('Error occurred while uploading goal: $e');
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

      final enc = await CryptoEngine.encryptMany([
        mGoal.currentAmount.toString(),
        mGoal.targetAmount.toString(),
        mGoal.progress.toString(),
        historyRawString,
        mGoal.currency,
        mGoal.targetDate,
        mGoal.pinned.toString(),
      ]);
      final encCurrent = enc[0];
      final encTarget = enc[1];
      final encProgress = enc[2];
      final encHistory = enc[3];
      final encCurrency = enc[4];
      final encTargetDate = enc[5];
      final encPinned = enc[6];

      final mGoalMap = mGoal.toSupabaseJson(user.id, localUsername, history); 
      
      mGoalMap['current_amount'] = encCurrent['ciphertext'];
      mGoalMap['target_amount'] = encTarget['ciphertext'];
      mGoalMap['progress'] = encProgress['ciphertext'];
      mGoalMap['history'] = encHistory['ciphertext'];
      mGoalMap['currency'] = encCurrency['ciphertext'];
      mGoalMap['target_date'] = encTargetDate['ciphertext'];
      mGoalMap['pinned'] = encPinned['ciphertext'];
      
      mGoalMap['iv'] = _joinIvBundle([
        encCurrent['iv']!,
        encTarget['iv']!,
        encProgress['iv']!,
        encHistory['iv']!,
        encCurrency['iv']!,
        encTargetDate['iv']!,
        encPinned['iv']!,
      ]);
      mGoalMap['updated_at'] = DateTime.now().toIso8601String();

      await _supabase.from('money_goals').upsert(mGoalMap);
      await _markGoalsSynced([mGoal.id]);
    } catch (e) {
      print('Error occurred while uploading money goal: $e');
    }
  }

  static Future<bool> setupCryptoForNewUser(String password) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return false;

    try {
      final saltKey = await AesGcm.with256bits().newSecretKey();
      final saltBytes = Uint8List.fromList(
        (await saltKey.extractBytes()).take(16).toList(),
      );
      final salt = base64Encode(saltBytes);

      Uint8List dekBytes;
      try {
        dekBytes = await CryptoEngine.getDekBytes();
      } catch (_) {
        final k = await AesGcm.with256bits().newSecretKey();
        dekBytes = Uint8List.fromList(await k.extractBytes());
      }

      final encryptedDekPayload = await CryptoEngine.wrapDekWithPassword(
        dekBytes: dekBytes,
        password: password,
        saltBase64: salt,
      );

      await _supabase.from('user_crypto_profiles').insert({
        'user_id': user.id,
        'crypto_salt': salt,
        'encrypted_dek': encryptedDekPayload,
      });

      await CryptoEngine.saveLocalKey(dekBytes);
      return true;
    } catch (e) {
      print('Error setting up encryption: $e');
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

      final dekBytes = await CryptoEngine.unwrapDekWithPassword(
        encryptedDekPayload: encryptedDekPayload,
        password: password,
        saltBase64: saltBase64,
      );

      await CryptoEngine.saveLocalKey(dekBytes);

      if (!CryptoEngine.isW11DekPayload(encryptedDekPayload)) {
        try {
          final upgraded = await CryptoEngine.wrapDekWithPassword(
            dekBytes: dekBytes,
            password: password,
            saltBase64: saltBase64,
          );
          await _supabase.from('user_crypto_profiles').update({
            'encrypted_dek': upgraded,
          }).eq('user_id', user.id);
        } catch (_) {}
      }

      return true;
    } catch (e) {
      print('Error restoring key: $e');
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
      if (username == null || username.isEmpty) {
        throw Exception('Username not found');
      }
      final fakeEmail = '$username@mygoalsapp.com';

      await _supabase.auth.signInWithPassword(
        email: fakeEmail,
        password: oldPassword,
      );

      final cryptoResponse = await _supabase
          .from('user_crypto_profiles')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (cryptoResponse == null) return false;

      final String saltBase64 = cryptoResponse['crypto_salt'];
      final dekBytes = await CryptoEngine.getDekBytes();

      final newEncryptedDekPayload = await CryptoEngine.wrapDekWithPassword(
        dekBytes: dekBytes,
        password: newPassword,
        saltBase64: saltBase64,
      );

      await _supabase.auth.updateUser(UserAttributes(password: newPassword));
      await _supabase.from('user_crypto_profiles').update({
        'encrypted_dek': newEncryptedDekPayload,
      }).eq('user_id', user.id);

      return true;
    } catch (e) {
      print('Error changing password: $e');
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

  static Future<void> uploadAvatar(File avatarFile) async {
    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    try {
      final fileBytes = await avatarFile.readAsBytes();
      final encrypted = await CryptoEngine.encryptBytes(
        Uint8List.fromList(fileBytes),
      );

      await _supabase.storage.from('avatars').uploadBinary(
        user.id,
        encrypted,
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
      final List<int> downloadedBytes =
          await _supabase.storage.from('avatars').download(
        user.id,

        cacheNonce: DateTime.now().millisecondsSinceEpoch.toString(),
      );
      if (downloadedBytes.length < 12) return null;

      final decryptedList = await CryptoEngine.decryptBytes(
        Uint8List.fromList(downloadedBytes),
      );
      await SecureStorageService.saveAvatarBytes(decryptedList);
      if (kIsWeb) return null;

      final directory = await getApplicationDocumentsDirectory();
      final localFile = File('${directory.path}/avatar.png');
      await localFile.writeAsBytes(decryptedList);
      return localFile;
    } catch (e) {
      print('downloadAvatar error: $e');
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
    if (isSyncing.value) {
      _syncQueued = true;
      return;
    }
    if (!await _hasInternet()) return;
    if (!await CryptoEngine.initLocalKey()) return;
    isSyncing.value = true;
    try {
      await _sendAllDataToServerUnlocked();
    } finally {
      isSyncing.value = false;
      if (_syncQueued) {
        _syncQueued = false;
        unawaited(syncUpThenDown());
      }
    }
  }

  static Future<void> _syncAiChats(String userId, String username) async {
    try {
      final remote = await _supabase
          .from('ai_chats_data')
          .select('chats, iv')
          .eq('user_id', userId)
          .maybeSingle();
      if (remote != null && remote['chats'] != null && remote['iv'] != null) {
        final decrypted = await CryptoEngine.decryptString(
          remote['chats'],
          remote['iv'],
        );
        if (decrypted.trim().isNotEmpty) {
          final List decoded = jsonDecode(decrypted);
          await SecureAiStorageService.mergeServerSessions(
            decoded.map((e) => AiHistorySession.fromJson(e)).toList(),
          );
        }
      }

      final sessions = await SecureAiStorageService.getSessionsForSync();
      if (sessions.isEmpty) return;
      final encrypted = await CryptoEngine.encryptString(
        jsonEncode(sessions.map((s) => s.toJson()).toList()),
      );
      await _supabase.from('ai_chats_data').upsert({
        'user_id': userId,
        'username': username,
        'chats': encrypted['ciphertext'],
        'iv': encrypted['iv'],
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      print('error while syncing ai chats: $e');
    }
  }

  static Future<void> _sendAllDataToServerUnlocked() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    final tombstones = await _getTombstones();

    try {
      try { await _supabase.auth.refreshSession(); } catch (_) {}

      final localAvatar = await SecureStorageService.getLocalAvatar();
      if (localAvatar != null) await uploadAvatar(localAvatar);

      final localName = await SecureStorageService.getName() ?? '';
      final localUsername = await SecureStorageService.getMail() ?? '';
      await _syncAiChats(user.id, localUsername);
      
      final encryptedNameData = await CryptoEngine.encryptString(localName);

      await _supabase.from('profiles').upsert({
        'id': user.id,
        'username': localUsername, 
        'name': '${encryptedNameData['iv']}:${encryptedNameData['ciphertext']}', 
        'updated_at': DateTime.now().toIso8601String(),
      });

      final regularGoals = await SecureGoalsStorageService.getGoals();
      final List<Map<String, dynamic>> regularGoalsData = [];

      for (var goal in regularGoals) {
        if (tombstones.contains(goal.id)) continue; 

        final tasks = await SecureGoalsStorageService.getGoalTasks(goal.id);
        final filteredTasks = tasks.where((t) => !tombstones.contains(t.id)).toList();
        final tasksJson = filteredTasks.map((t) => t.toJson()).toList();
        final tasksRawString = jsonEncode(tasksJson);

        final enc = await CryptoEngine.encryptMany([
          goal.name,
          tasksRawString,
          goal.emoji,
          goal.date,
          goal.progress.toString(),
          goal.pinned.toString(),
        ]);
        final encName = enc[0];
        final encTasks = enc[1];
        final encEmoji = enc[2];
        final encDate = enc[3];
        final encProgress = enc[4];
        final encPinned = enc[5];

        final goalMap = goal.toSupabaseJson(user.id, localUsername);
        
        goalMap['name'] = encName['ciphertext'];
        goalMap['tasks'] = encTasks['ciphertext'];
        goalMap['emoji'] = encEmoji['ciphertext'];
        goalMap['date'] = encDate['ciphertext'];
        goalMap['progress'] = encProgress['ciphertext'];
        goalMap['pinned'] = encPinned['ciphertext'];
        
        goalMap['iv'] = _joinIvBundle([
          encName['iv']!,
          encTasks['iv']!,
          encEmoji['iv']!,
          encDate['iv']!,
          encProgress['iv']!,
          encPinned['iv']!,
        ]);
        goalMap['updated_at'] = DateTime.now().toIso8601String();
        
        regularGoalsData.add(goalMap);
      }

      if (regularGoalsData.isNotEmpty) {
        await _supabase.from('regular_goals').upsert(regularGoalsData);
        await _markGoalsSynced(regularGoalsData.map((g) => g['id'].toString()));
      }

      final moneyGoals = await SecureMoneyGoalsStorageService.getGoals();
      final List<Map<String, dynamic>> moneyGoalsData = [];

      for (var mGoal in moneyGoals) {
        if (tombstones.contains(mGoal.id)) continue;

        final history = await SecureMoneyGoalsStorageService.getHistory(mGoal.id);
        final historyJson = history.map((e) => e.toJson()).toList();
        final historyRawString = jsonEncode(historyJson);

        final enc = await CryptoEngine.encryptMany([
          mGoal.currentAmount.toString(),
          mGoal.targetAmount.toString(),
          mGoal.progress.toString(),
          historyRawString,
          mGoal.currency,
          mGoal.targetDate,
          mGoal.pinned.toString(),
        ]);
        final encCurrent = enc[0];
        final encTarget = enc[1];
        final encProgress = enc[2];
        final encHistory = enc[3];
        final encCurrency = enc[4];
        final encTargetDate = enc[5];
        final encPinned = enc[6];

        final mGoalMap = mGoal.toSupabaseJson(user.id, localUsername, history); 
        
        mGoalMap['current_amount'] = encCurrent['ciphertext'];
        mGoalMap['target_amount'] = encTarget['ciphertext'];
        mGoalMap['progress'] = encProgress['ciphertext'];
        mGoalMap['history'] = encHistory['ciphertext'];
        mGoalMap['currency'] = encCurrency['ciphertext'];
        mGoalMap['target_date'] = encTargetDate['ciphertext'];
        mGoalMap['pinned'] = encPinned['ciphertext'];
        
        mGoalMap['iv'] = _joinIvBundle([
          encCurrent['iv']!,
          encTarget['iv']!,
          encProgress['iv']!,
          encHistory['iv']!,
          encCurrency['iv']!,
          encTargetDate['iv']!,
          encPinned['iv']!,
        ]);
        mGoalMap['updated_at'] = DateTime.now().toIso8601String();
        
        moneyGoalsData.add(mGoalMap);
      }

      if (moneyGoalsData.isNotEmpty) {
        await _supabase.from('money_goals').upsert(moneyGoalsData);
        await _markGoalsSynced(moneyGoalsData.map((g) => g['id'].toString()));
      }

      final plannerTasks = await SecurePlannerStorageService.getTasks();
      final filteredPlannerTasks = plannerTasks.where((t) => !tombstones.contains(t.id)).toList();

      var skipPlannerUpload = false;
      if (filteredPlannerTasks.isEmpty) {
        final remotePlanner = await _supabase
            .from('planner_data')
            .select('updated_at')
            .eq('user_id', user.id)
            .maybeSingle();
        skipPlannerUpload = remotePlanner != null;
      }
      if (!skipPlannerUpload) {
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

      await uploadStatistics();
      await uploadWaveAgentSettings();
    } catch (e) {
      print('error while syncing: $e');
    }
  }

  static Future<void> downloadAllDataFromServer() async {
    if (isSyncing.value) {
      _syncQueued = true;
      return;
    }
    if (!await _hasInternet()) return;
    if (!await CryptoEngine.initLocalKey()) return;
    isSyncing.value = true;
    try {
      await _downloadAllDataFromServerUnlocked();
    } finally {
      isSyncing.value = false;
      if (_syncQueued) {
        _syncQueued = false;
        unawaited(syncUpThenDown());
      }
    }
  }

  static Future<void> _downloadAllDataFromServerUnlocked() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    final tombstones = await _getTombstones();

    try {
      final syncedBeforeRegular = await _getSyncedGoalIds();
      final prefetch = await Future.wait<dynamic>([
        _supabase.from('profiles').select().eq('id', user.id).maybeSingle(),
        _supabase.from('regular_goals').select().eq('user_id', user.id),
        _supabase.from('money_goals').select().eq('user_id', user.id),
        _supabase.from('planner_data').select().eq('user_id', user.id).maybeSingle(),
        _supabase.from('ai_chats_data').select().eq('user_id', user.id).maybeSingle(),
        SecureGoalsStorageService.getGoals(),
        SecureMoneyGoalsStorageService.getGoals(),
      ]);
      final profileResponse = prefetch[0] as Map<String, dynamic>?;
      final regularResponse = (prefetch[1] as List?) ?? const [];
      final moneyResponse = (prefetch[2] as List?) ?? const [];
      final plannerResponse = prefetch[3] as Map<String, dynamic>?;
      final aiResponse = prefetch[4] as Map<String, dynamic>?;
      final localGoals = prefetch[5] as List<GoalModel>;
      final localMoneyGoals = prefetch[6] as List<MoneyGoalModel>;

      try {
        if (aiResponse != null &&
            aiResponse['chats'] != null &&
            aiResponse['iv'] != null) {
          final decAiRaw = await CryptoEngine.decryptString(
            aiResponse['chats'],
            aiResponse['iv'],
          );
          if (decAiRaw.trim().isNotEmpty) {
            final List decodedAiList = jsonDecode(decAiRaw);
            final restoredSessions =
                decodedAiList.map((e) => AiHistorySession.fromJson(e)).toList();
            if (restoredSessions.isNotEmpty) {
              await SecureAiStorageService.mergeServerSessions(
                restoredSessions,
              );
            }
          }
        }
      } catch (e) {
        print('Error restoring ai chats: $e');
      }

      if (profileResponse != null && profileResponse['name'] != null) {
        final String nameField = profileResponse['name'].toString();
        final sep = nameField.lastIndexOf(':');
        if (sep > 0 && sep < nameField.length - 1) {
          try {
            final decryptedName = await CryptoEngine.decryptString(
              nameField.substring(sep + 1),
              nameField.substring(0, sep),
            );
            if (decryptedName.trim().isNotEmpty) {
              await SecureStorageService.saveName(decryptedName);
            }
          } catch (e) {
            print('Failed to decrypt profile name: $e');
          }
        }
        await SecureStorageService.saveMail(profileResponse['username'] ?? '');
      }

      if (regularResponse.isNotEmpty || localGoals.isNotEmpty) {
        final serverGoalIds = regularResponse.map((e) => e['id'].toString()).toSet();

        for (var localGoal in localGoals) {
          final deletedElsewhere = !serverGoalIds.contains(localGoal.id) &&
              syncedBeforeRegular.contains(localGoal.id);
          if (tombstones.contains(localGoal.id) || deletedElsewhere) {
            await SecureGoalsStorageService.removeGoalLocally(localGoal.id);
            if (deletedElsewhere) await _unmarkGoalSynced(localGoal.id);
          }
        }

        await _markGoalsSynced(serverGoalIds.where((id) => !tombstones.contains(id)));

        for (var item in regularResponse) {
          final String serverGoalId = item['id'].toString();
          if (tombstones.contains(serverGoalId)) continue;
          try {
            List? savedTasksList;
            var decrypted = false;
            if (item['iv'] != null) {
              final ivParts = _splitIvBundle(item['iv'] as String);

              if (ivParts.length == 6) {
                final dec = await Future.wait([
                  CryptoEngine.decryptString(item['name'], ivParts[0]),
                  CryptoEngine.decryptString(item['tasks'], ivParts[1]),
                  CryptoEngine.decryptString(item['emoji'] ?? '', ivParts[2]),
                  CryptoEngine.decryptString(item['date'] ?? '', ivParts[3]),
                  CryptoEngine.decryptString(item['progress'] ?? '0.0', ivParts[4]),
                  CryptoEngine.decryptString(item['pinned'] ?? 'false', ivParts[5]),
                ]);
                item['name'] = dec[0];
                savedTasksList = jsonDecode(dec[1]) as List?;
                item['tasks'] = savedTasksList;
                item['emoji'] = dec[2];
                item['date'] = dec[3];
                item['progress'] = double.tryParse(dec[4]) ?? 0.0;
                item['pinned'] = dec[5] == 'true';
                decrypted = true;
              } else if (ivParts.length == 2) {
                final dec = await Future.wait([
                  CryptoEngine.decryptString(item['name'], ivParts[0]),
                  CryptoEngine.decryptString(item['tasks'], ivParts[1]),
                ]);
                item['name'] = dec[0];
                savedTasksList = jsonDecode(dec[1]) as List?;
                item['tasks'] = savedTasksList;
                item['emoji'] = '';
                item['date'] = '';
                item['progress'] = 0.0;
                item['pinned'] = false;
                decrypted = true;
              }
            }

            if (!decrypted && item['iv'] != null) {
              print('Skip goal $serverGoalId: bad iv bundle');
              continue;
            }

            item['id'] = serverGoalId;
            final goal = GoalModel.fromJson(item);
            await SecureGoalsStorageService.saveGoalLocally(goal);
            if (savedTasksList != null) {
              final List<TaskModel> parsedTasks = [];
              for (var taskJson in savedTasksList) {
                try {
                  final task = TaskModel.fromJson(taskJson);
                  if (!tombstones.contains(task.id)) {
                    parsedTasks.add(task);
                  }
                } catch (e) {
                  print('Error parsing TaskModel: $e');
                }
              }
              await SecureGoalsStorageService.replaceGoalTasks(goal.id, parsedTasks);
            }
          } catch (e) {
            print('Error uploading goal $serverGoalId: $e');
          }
        }
      }

      final syncedBeforeMoney = await _getSyncedGoalIds();

      if (moneyResponse.isNotEmpty || localMoneyGoals.isNotEmpty) {
        final serverMoneyGoalIds = moneyResponse.map((e) => e['id'].toString()).toSet();

        for (var localMGoal in localMoneyGoals) {
          final deletedElsewhere = !serverMoneyGoalIds.contains(localMGoal.id) &&
              syncedBeforeMoney.contains(localMGoal.id);
          if (tombstones.contains(localMGoal.id) || deletedElsewhere) {
            await SecureMoneyGoalsStorageService.removeGoalLocally(localMGoal.id);
            if (deletedElsewhere) await _unmarkGoalSynced(localMGoal.id);
          }
        }

        await _markGoalsSynced(serverMoneyGoalIds.where((id) => !tombstones.contains(id)));

        for (var item in moneyResponse) {
          final String serverMGoalId = item['id'].toString();
          if (tombstones.contains(serverMGoalId)) continue;
          try {
            List? fetchedHistoryList;
            var decrypted = false;
            if (item['iv'] != null) {
              final ivParts = _splitIvBundle(item['iv'] as String);

              if (ivParts.length == 7) {
                final dec = await Future.wait([
                  CryptoEngine.decryptString(item['current_amount'], ivParts[0]),
                  CryptoEngine.decryptString(item['target_amount'], ivParts[1]),
                  CryptoEngine.decryptString(item['progress'], ivParts[2]),
                  CryptoEngine.decryptString(item['history'], ivParts[3]),
                  CryptoEngine.decryptString(item['currency'] ?? '', ivParts[4]),
                  CryptoEngine.decryptString(item['target_date'] ?? '', ivParts[5]),
                  CryptoEngine.decryptString(item['pinned'] ?? 'false', ivParts[6]),
                ]);
                item['current_amount'] = double.tryParse(dec[0]) ?? 0.0;
                item['target_amount'] = double.tryParse(dec[1]) ?? 0.0;
                item['progress'] = double.tryParse(dec[2]) ?? 0.0;
                fetchedHistoryList = jsonDecode(dec[3]) as List?;
                item['history'] = fetchedHistoryList;
                item['currency'] = dec[4];
                item['target_date'] = dec[5];
                item['pinned'] = dec[6] == 'true';
                decrypted = true;
              } else if (ivParts.length == 4) {
                final dec = await Future.wait([
                  CryptoEngine.decryptString(item['current_amount'], ivParts[0]),
                  CryptoEngine.decryptString(item['target_amount'], ivParts[1]),
                  CryptoEngine.decryptString(item['progress'], ivParts[2]),
                  CryptoEngine.decryptString(item['history'], ivParts[3]),
                ]);
                item['current_amount'] = double.tryParse(dec[0]) ?? 0.0;
                item['target_amount'] = double.tryParse(dec[1]) ?? 0.0;
                item['progress'] = double.tryParse(dec[2]) ?? 0.0;
                fetchedHistoryList = jsonDecode(dec[3]) as List?;
                item['history'] = fetchedHistoryList;
                item['currency'] = '';
                item['target_date'] = '';
                item['pinned'] = false;
                decrypted = true;
              }
            }

            if (!decrypted && item['iv'] != null) {
              print('Skip money goal $serverMGoalId: bad iv bundle');
              continue;
            }

            item['id'] = serverMGoalId;
            final mGoal = MoneyGoalModel.fromJson(item);
            await SecureMoneyGoalsStorageService.saveGoalLocally(mGoal);
            if (fetchedHistoryList != null) {
              final fetchedHistory = fetchedHistoryList.map((e) => MoneyHistoryEntry.fromJson(e)).toList();

              await const FlutterSecureStorage().write(
                key: 'money_history_${mGoal.id}', 
                value: jsonEncode(fetchedHistory.map((e) => e.toJson()).toList()),
              );
            }
          } catch (e) {
            print('Error uploading money goal $serverMGoalId: $e');
          }
        }
      }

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
      await downloadStatisticsFromServer();
      await downloadWaveAgentSettings();
      LocalDataBus.notifyGoals();
      LocalDataBus.notifyGoalTasks();
      LocalDataBus.notifyMoneyGoals();
      LocalDataBus.notifyPlanner();
    } catch (e) {
      print('Error decrypting: $e');
    }
    try {
      await downloadAvatar();
    } catch (e) {
      print('Error uploading avatar: $e');
    }
  }
  static Future<void> deleteRegularGoalFromServer(String goalId) async {
    await _addTombstone(goalId);
    await SecureGoalsStorageService.removeGoalLocally(goalId);

    if (await _hasInternet()) {
      try {
        await _supabase.from('regular_goals').delete().eq('id', goalId);
        await _unmarkGoalSynced(goalId);
        await _removeTombstone(goalId);
      } catch (e) {
        print('Failed to delete goal from server: $e');
      }
    }
  }

  static Future<void> deleteMoneyGoalFromServer(String goalId) async {
    await _addTombstone(goalId);
    await SecureMoneyGoalsStorageService.removeGoalLocally(goalId);

    if (await _hasInternet()) {
      try {
        await _supabase.from('money_goals').delete().eq('id', goalId);
        await _unmarkGoalSynced(goalId);
        await _removeTombstone(goalId);
      } catch (e) {
        print('Failed to delete money goal from server: $e');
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
      statsMap['yearWraps'] = await SecureYearWrapStorage.toSyncJson();

      final statsRawString = jsonEncode(statsMap);
      final encStats = await CryptoEngine.encryptString(statsRawString);

      await _supabase.from('user_statistics').upsert({
        'user_id': user.id,
        'username': localUsername,
        'stats': encStats['ciphertext'],
        'iv': encStats['iv'],
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      print('Failed to upload statistics: $e');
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
            if (decodedJson['yearWraps'] != null) {
              await SecureYearWrapStorage.mergeFromSync(
                decodedJson['yearWraps'],
              );
            }
          }
        }
      }
    } catch (e) {
      print('Failed to download statistics: $e');
    }
  }
  static Future<void> uploadWaveAgentSettings() async {
    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    try {
      final localUsername = await SecureStorageService.getMail() ?? '';
      final profile = await SecureWaveAgentStorageService.getProfile();
      if (profile.updatedAt.millisecondsSinceEpoch == 0) return;
      final rawString = jsonEncode(profile.toJson());
      final encAgent = await CryptoEngine.encryptString(rawString);

      await _supabase.from('wave_agent_settings').upsert({
        'user_id': user.id,
        'username': localUsername,
        'agent_data': encAgent['ciphertext'],
        'iv': encAgent['iv'],
        'updated_at': profile.updatedAt.toUtc().toIso8601String(),
      });
    } catch (e) {
      print('Failed to upload Wave Agent settings: $e');
    }
  }

  static Future<void> downloadWaveAgentSettings() async {
    if (!await _hasInternet()) return;
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    try {
      final response = await _supabase
          .from('wave_agent_settings')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (response != null &&
          response['agent_data'] != null &&
          response['iv'] != null) {
        final decRaw = await CryptoEngine.decryptString(
          response['agent_data'],
          response['iv'],
        );

        if (decRaw.trim().isNotEmpty) {
          final Map<String, dynamic> decodedJson = jsonDecode(decRaw);
          if (decodedJson.isNotEmpty) {
            final serverProfile = WaveAgentProfile.fromJson(decodedJson);
            final localProfile =
                await SecureWaveAgentStorageService.getProfile();

            if (serverProfile.updatedAt.isAfter(localProfile.updatedAt)) {
              await SecureWaveAgentStorageService.saveProfile(
                name: serverProfile.name,
                color: serverProfile.color,
                updatedAt: serverProfile.updatedAt,
              );
            }
          }
        }
      }
    } catch (e) {
      print('Failed to download Wave Agent settings: $e');
    }
  }
}

class _LocalDataSnapshot {
  final List<GoalModel> goals;
  final Map<String, List<TaskModel>> goalTasks;
  final List<MoneyGoalModel> moneyGoals;
  final Map<String, List<MoneyHistoryEntry>> moneyHistory;
  final List<PlannerTask> planner;
  final List<AiHistorySession> aiSessions;
  final String? name;
  final Uint8List? avatarBytes;

  const _LocalDataSnapshot({
    required this.goals,
    required this.goalTasks,
    required this.moneyGoals,
    required this.moneyHistory,
    required this.planner,
    required this.aiSessions,
    required this.name,
    required this.avatarBytes,
  });
}

// this code was written by WAVES