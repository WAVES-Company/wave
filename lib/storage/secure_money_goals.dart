import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:wave/storage/model/money_goal_model.dart';
import 'package:wave/storage/model/money_history_goal_model.dart';
import 'package:wave/storage/local_data_bus.dart';
import 'package:wave/storage/secure_key.dart';
import 'package:wave/services/data_sync_service.dart';

class SecureMoneyGoalsStorageService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();
  static const String moneyGoalsKey = SecureKeys.mgoals;

  static Future<void> saveGoal(MoneyGoalModel goal) async {
    await DataSyncService.unmarkDeleted(goal.id);
    await saveGoalLocally(goal.copyWith(updatedAt: DateTime.now()));
    LocalDataBus.notifyMoneyGoals();
    DataSyncService.scheduleSendAllDataToServer();
  }

  static Future<void> saveGoalLocally(MoneyGoalModel goal) async {
    final goals = await getGoals();
    final index = goals.indexWhere((g) => g.id == goal.id);
    if (index != -1) {
      goals[index] = goal;
    } else {
      goals.add(goal);
    }
    
    await _storage.write(
      key: moneyGoalsKey, 
      value: jsonEncode(goals.map((g) => jsonEncode(g.toJson())).toList()),
    );
  }

  static Future<List<MoneyGoalModel>> getGoals() async {
    final data = await _storage.read(key: moneyGoalsKey);
    if (data == null) return [];
    final List decoded = jsonDecode(data);
    return decoded.map((e) => MoneyGoalModel.fromJson(jsonDecode(e))).toList();
  }

  static Future<void> updateGoal(MoneyGoalModel updatedGoal) async {
    final goals = await getGoals();
    final stamped = updatedGoal.copyWith(updatedAt: DateTime.now());
    final index = goals.indexWhere((g) => g.id == stamped.id);
    if (index != -1) {
      goals[index] = stamped;
      await _storage.write(key: moneyGoalsKey, value: jsonEncode(goals.map((g) => jsonEncode(g.toJson())).toList()));
      LocalDataBus.notifyMoneyGoals();
      DataSyncService.scheduleSendAllDataToServer();
    }
  }

  static Future<void> removeGoalLocally(String goalId) async {
    final goals = await getGoals();
    goals.removeWhere((g) => g.id == goalId);
    await _storage.write(key: moneyGoalsKey, value: jsonEncode(goals.map((g) => jsonEncode(g.toJson())).toList()));
    await _storage.delete(key: 'money_history_$goalId');
  }

  static Future<void> deleteGoal(String goalId) async {
    await removeGoalLocally(goalId);
    LocalDataBus.notifyMoneyGoals();
    DataSyncService.deleteMoneyGoalFromServer(goalId);
  }

  static Future<List<MoneyHistoryEntry>> getHistory(String goalId) async {
    final data = await _storage.read(key: 'money_history_$goalId');
    if (data == null) return [];
    final List decoded = jsonDecode(data);
    return decoded.map((e) => MoneyHistoryEntry.fromJson(e)).toList();
  }

  static Future<void> addHistory(String goalId, MoneyHistoryEntry entry) async {
    final history = await getHistory(goalId);
    history.insert(0, entry);
    final trimmed = history.take(5).toList();
    await _storage.write(key: 'money_history_$goalId', value: jsonEncode(trimmed.map((e) => e.toJson()).toList()));
    LocalDataBus.notifyMoneyGoals();
    DataSyncService.scheduleSendAllDataToServer();
  }
}

// this code was written by WAVES