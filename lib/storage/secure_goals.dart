import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart';
import 'package:wave/storage/local_data_bus.dart';
import 'package:wave/storage/secure_key.dart';
import 'package:wave/services/data_sync_service.dart';

class SecureGoalsStorageService {
  static const _storage = FlutterSecureStorage();
  static const String goalsKey = SecureKeys.goals;

  static String _tasksKey(String goalId) => 'goal_tasks_$goalId';

  static Future<List<String>> _readTaskJsonList(String goalId) async {
    final key = _tasksKey(goalId);
    try {
      final raw = await _storage.read(key: key);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          return decoded.map((e) => e.toString()).toList();
        }
      }
    } catch (_) {}

    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList(key);
      if (list != null && list.isNotEmpty) {
        await _storage.write(key: key, value: jsonEncode(list));
        return list;
      }
    } catch (_) {}
    return [];
  }

  static Future<void> _writeTaskJsonList(String goalId, List<String> tasksJson) async {
    final key = _tasksKey(goalId);
    await _storage.write(key: key, value: jsonEncode(tasksJson));
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(key);
    } catch (_) {}
  }

  static Future<void> saveGoal(GoalModel goal) async {
    await DataSyncService.unmarkDeleted(goal.id);
    await saveGoalLocally(goal.copyWith(updatedAt: DateTime.now()));
    LocalDataBus.notifyGoals();
    DataSyncService.scheduleSendAllDataToServer();
  }

  static Future<void> saveGoalLocally(GoalModel goal) async {
    final goals = await getGoals();

    final index = goals.indexWhere((g) => g.id == goal.id);
    if (index != -1) {
      goals[index] = goal;
    } else {
      goals.add(goal);
    }

    await _storage.write(
      key: goalsKey,
      value: jsonEncode(goals.map((g) => jsonEncode(g.toJson())).toList()),
    );
  }

  static Future<void> updateGoal(GoalModel updatedGoal) async {
    final goals = await getGoals();
    final stamped = updatedGoal.copyWith(updatedAt: DateTime.now());
    final index = goals.indexWhere((g) => g.id == stamped.id);
    if (index != -1) {
      goals[index] = stamped;
      await _storage.write(key: goalsKey, value: jsonEncode(goals.map((g) => jsonEncode(g.toJson())).toList()));
      LocalDataBus.notifyGoals();
      DataSyncService.scheduleSendAllDataToServer();
    }
  }

  static Future<void> removeGoalLocally(String goalId) async {
    final goals = await getGoals();
    goals.removeWhere((g) => g.id == goalId);
    await _storage.write(key: goalsKey, value: jsonEncode(goals.map((g) => jsonEncode(g.toJson())).toList()));
    await _clearGoalTasks(goalId);
  }

  static Future<void> deleteGoal(String goalId) async {
    await removeGoalLocally(goalId);
    LocalDataBus.notifyGoals();
    LocalDataBus.notifyGoalTasks();
    DataSyncService.deleteRegularGoalFromServer(goalId);
  }

  static Future<void> _clearGoalTasks(String goalId) async {
    final key = _tasksKey(goalId);
    try {
      await _storage.delete(key: key);
    } catch (_) {}
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(key);
    } catch (_) {}
  }

  static Future<List<GoalModel>> getGoals() async {
    final data = await _storage.read(key: goalsKey);
    if (data == null) return [];
    final List decoded = jsonDecode(data);
    return decoded.map((e) => GoalModel.fromJson(jsonDecode(e))).toList();
  }

  static Future<List<TaskModel>> getGoalTasks(String goalId) async {
    final tasksJson = await _readTaskJsonList(goalId);
    return tasksJson.map((t) => TaskModel.fromJson(jsonDecode(t))).toList();
  }

  static Future<void> saveGoalTask(String goalId, TaskModel task) async {
    await DataSyncService.unmarkDeleted(task.id);
    final tasksJson = await _readTaskJsonList(goalId);
    final stamped = task.copyWith(updatedAt: DateTime.now(), goalId: task.goalId ?? goalId);
    final index = tasksJson.indexWhere((t) {
      try {
        return jsonDecode(t)['id']?.toString() == stamped.id;
      } catch (_) {
        return false;
      }
    });
    if (index != -1) {
      tasksJson[index] = jsonEncode(stamped.toJson());
    } else {
      tasksJson.add(jsonEncode(stamped.toJson()));
    }
    await _writeTaskJsonList(goalId, tasksJson);
    LocalDataBus.notifyGoalTasks();
    DataSyncService.scheduleSendAllDataToServer();
  }

  static Future<void> replaceGoalTasks(String goalId, List<TaskModel> tasks) async {
    final tasksJson = tasks.map((t) => jsonEncode(t.toJson())).toList();
    await _writeTaskJsonList(goalId, tasksJson);
  }

  static Future<void> updateGoalTask(String goalId, TaskModel task) async {
    final tasksJson = await _readTaskJsonList(goalId);
    final stamped = task.copyWith(updatedAt: DateTime.now(), goalId: task.goalId ?? goalId);
    final index = tasksJson.indexWhere((t) {
      try {
        return jsonDecode(t)['id']?.toString() == stamped.id;
      } catch (_) {
        return false;
      }
    });
    if (index != -1) {
      tasksJson[index] = jsonEncode(stamped.toJson());
    } else {
      tasksJson.add(jsonEncode(stamped.toJson()));
    }
    await _writeTaskJsonList(goalId, tasksJson);
    LocalDataBus.notifyGoalTasks();
    DataSyncService.scheduleSendAllDataToServer();
  }

  static Future<void> deleteGoalTask(String goalId, String taskId) async {
    await DataSyncService.markDeleted(taskId);
    final tasksJson = await _readTaskJsonList(goalId);
    tasksJson.removeWhere((t) {
      try {
        return jsonDecode(t)['id']?.toString() == taskId;
      } catch (_) {
        return false;
      }
    });
    await _writeTaskJsonList(goalId, tasksJson);
    LocalDataBus.notifyGoalTasks();
    DataSyncService.scheduleSendAllDataToServer();
  }
}

// this code was written by WAVES
