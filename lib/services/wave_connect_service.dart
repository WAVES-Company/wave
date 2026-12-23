
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wave/main.dart';
import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart';
import 'package:wave/services/data_sync_service.dart';
import 'package:wave/services/reminder_sync.dart';
import 'package:wave/storage/secure.dart';
import 'package:wave/storage/secure_goals.dart';
import 'package:wave/storage/secure_money_goals.dart';
import 'package:wave/storage/secure_planner.dart';
import 'package:wave/storage/secure_statistics.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:wave/storage/model/money_goal_model.dart';
import 'package:wave/storage/model/planner_model.dart';

class WaveConnectService {
  WaveConnectService._();

  static final WaveConnectService instance = WaveConnectService._();

  final SupabaseClient _client = Supabase.instance.client;

  RealtimeChannel? _channel;

  bool _isConnected = false;
  String? _activeUserId;

  final Set<String> _processingRequests = {};

  bool get isConnected => _isConnected;

  Future<void> start() async {
    final user = _client.auth.currentUser;

    if (user == null) {
      debugPrint('[WAVE CONNECT] ERROR: user is null');
      throw Exception('User is not authenticated');
    }

    if (_activeUserId == user.id && _channel != null) {
      debugPrint('[WAVE CONNECT] Already started');
      return;
    }

    await stop();

    _activeUserId = user.id;

    debugPrint('[WAVE CONNECT] Starting for ${user.id}');

    _channel = _client
        .channel('wave-connect-${user.id}')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'wave_connect_requests',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: user.id,
          ),
          callback: (payload) {
            debugPrint('[WAVE CONNECT] INSERT: ${payload.newRecord}');

            final id = payload.newRecord['id']?.toString();

            if (id != null && id.isNotEmpty) {
              unawaited(_processRequest(id));
            }
          },
        )
        .subscribe((status, error) {
          debugPrint('[WAVE CONNECT] Realtime status: $status');

          if (error != null) {
            debugPrint('[WAVE CONNECT] Realtime ERROR: $error');
          }

          _isConnected =
              status == RealtimeSubscribeStatus.subscribed;

          if (_isConnected) {
            debugPrint('[WAVE CONNECT] Connected successfully');
            unawaited(_recoverPendingRequests());
          }
        });
  }

  Future<void> stop() async {
    final channel = _channel;

    _channel = null;
    _activeUserId = null;
    _isConnected = false;
    _processingRequests.clear();

    if (channel != null) {
      await _client.removeChannel(channel);
    }
  }


  Future<void> _recoverPendingRequests() async {
    final user = _client.auth.currentUser;

    if (user == null || user.id != _activeUserId) return;

    try {
      final rows = await _client
          .from('wave_connect_requests')
          .select('id')
          .eq('user_id', user.id)
          .eq('status', 'pending')
          .gt(
            'expires_at',
            DateTime.now().toUtc().toIso8601String(),
          )
          .order('created_at');

      for (final row in rows) {
        final id = row['id']?.toString();

        if (id != null && id.isNotEmpty) {
          await _processRequest(id);
        }
      }
    } catch (e) {
      debugPrint('WAVE Connect recovery error: $e');
    }
  }

  Future<void> _processRequest(String requestId) async {
    if (_processingRequests.contains(requestId)) return;

    _processingRequests.add(requestId);

    debugPrint('[WAVE CONNECT] Processing: $requestId');

    try {
      final claimed = await _client.rpc(
        'wave_connect_claim_request',
        params: {
          'p_request_id': requestId,
        },
      );

      debugPrint('[WAVE CONNECT] CLAIM RESULT: $claimed');

      if (claimed == null) {
        debugPrint('[WAVE CONNECT] CLAIM RETURNED NULL');
        return;
      }

      final claim = Map<String, dynamic>.from(claimed as Map);
      final rawData = claim['request_data'];

      if (rawData is! Map) {
        debugPrint('[WAVE CONNECT] INVALID REQUEST DATA: $rawData');

        await _complete(
          requestId,
          {'success': false, 'error': 'INVALID_REQUEST_DATA'},
          'failed',
        );
        return;
      }

      final request = Map<String, dynamic>.from(rawData);

      debugPrint('[WAVE CONNECT] ACTION: ${request['action']}');

      final result = await _executeRequest(request);

      debugPrint('[WAVE CONNECT] EXECUTION RESULT: $result');

      await _complete(
        requestId,
        result,
        result['success'] == true ? 'completed' : 'failed',
      );

      debugPrint('[WAVE CONNECT] REQUEST COMPLETED');
    } catch (e, stack) {
      debugPrint('[WAVE CONNECT] ERROR: $e');
      debugPrint('$stack');
    } finally {
      _processingRequests.remove(requestId);
    }
  }

  Future<void> _complete(
    String requestId,
    Map<String, dynamic> response,
    String status,
  ) async {
    await _client.rpc(
      'wave_connect_complete_request',
      params: {
        'p_request_id': requestId,
        'p_response_data': response,
        'p_status': status,
      },
    );
  }


  String _str(Map args, String key, [String fallback = '']) {
    return args[key]?.toString() ?? fallback;
  }

  double _num(Map args, String key, double fallback) {
    final value = args[key];
    return value is num ? value.toDouble() : fallback;
  }

  bool _bool(Map args, String key, [bool fallback = false]) {
    final value = args[key];
    return value is bool ? value : fallback;
  }

  Importance? _importance(Map args, [Importance? fallback]) {
    switch (args['importance']) {
      case 'high':
        return Importance.high;
      case 'medium':
        return Importance.medium;
      case 'low':
        return Importance.low;
      default:
        return fallback;
    }
  }

  DateTime? _parseDate(String value) {
    if (value.isEmpty) return null;

    final parsed = DateTime.tryParse(value);
    if (parsed != null) return parsed;

    final parts = value.split('.');
    if (parts.length != 3) return null;

    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final year = int.tryParse(parts[2]);

    if (day == null || month == null || year == null) {
      return null;
    }

    return DateTime(year, month, day);
  }

  TimeOfDay _parseTime(
    String value, [
    TimeOfDay? fallback,
  ]) {
    final defaultTime =
        fallback ?? const TimeOfDay(hour: 12, minute: 0);

    if (value.isEmpty) return defaultTime;

    final parts = value.split(':');
    if (parts.length != 2) return defaultTime;

    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);

    if (hour == null ||
        minute == null ||
        hour < 0 ||
        hour > 23 ||
        minute < 0 ||
        minute > 59) {
      return defaultTime;
    }

    return TimeOfDay(hour: hour, minute: minute);
  }

  Future<void> _sync() async {
    await DataSyncService.sendAllDataToServer();
  }


  String? _permissionForAction(String action) {
    const readActions = {
      'get_goals',
      'get_money_goals',
      'get_tasks',
      'get_planner_tasks',
      'get_stats',
    };

    const goalActions = {
      'create_goal',
      'edit_goal',
      'delete_goal',
      'pin_goal',
      'create_money_goal',
      'edit_money_goal',
      'delete_money_goal',
    };

    const taskActions = {
      'create_task',
      'edit_task',
      'toggle_task_completion',
      'delete_task',
      'create_planner_task',
      'edit_planner_task',
      'duplicate_planner_task',
      'toggle_planner_task_completion',
      'delete_planner_task',
    };

    if (readActions.contains(action)) return 'read';
    if (goalActions.contains(action)) return 'write_goals';
    if (taskActions.contains(action)) return 'write_tasks';

    return null;
  }


  Future<Map<String, dynamic>> _executeRequest(
    Map<String, dynamic> request,
  ) async {
    final action = _str(request, 'action');
    final rawArgs = request['args'];

    if (action.isEmpty || rawArgs is! Map) {
      return {
        'success': false,
        'error': 'INVALID_REQUEST',
      };
    }

    final args = Map<String, dynamic>.from(rawArgs);

    if (_permissionForAction(action) == null) {
      return {
        'success': false,
        'error': 'ACTION_NOT_ALLOWED',
      };
    }

    switch (action) {

      case 'get_goals':
        final goals = await SecureGoalsStorageService.getGoals();

        return {
          'success': true,
          'goals': goals.map((g) => g.toJson()).toList(),
        };

      case 'get_money_goals':
        final goals =
            await SecureMoneyGoalsStorageService.getGoals();

        return {
          'success': true,
          'moneyGoals': goals.map((g) => g.toJson()).toList(),
        };

      case 'get_tasks':
        final goals = await SecureGoalsStorageService.getGoals();
        final result = <Map<String, dynamic>>[];

        for (final goal in goals) {
          final tasks =
              await SecureGoalsStorageService.getGoalTasks(goal.id);

          result.addAll(tasks.map((t) => t.toJson()));
        }

        return {
          'success': true,
          'tasks': result,
        };

      case 'get_planner_tasks':
        final tasks = await SecurePlannerStorageService.getTasks();

        return {
          'success': true,
          'tasks': tasks.map((t) => t.toJson()).toList(),
        };

      case 'get_stats':
        final stats = await SecureStatisticsStorageService.getStats();

        return {
          'success': true,
          'stats': {
            'streakDays': stats.streakDays,
            'lastCompletedDay':
                stats.lastCompletedDay?.toIso8601String(),
          },
        };

      case 'create_goal':
        final goal = GoalModel(
          name: _str(args, 'name', '👍'),
          emoji: _str(args, 'emoji', '🎯'),
          date: _str(args, 'date'),
          progress: 0.0,
        );

        await SecureGoalsStorageService.saveGoal(goal);
        await DataSyncService.uploadSingleRegularGoal(goal);

        return {
          'success': true,
          'action': action,
          'goalId': goal.id,
        };

      case 'edit_goal':
      case 'pin_goal':
      case 'delete_goal':
        final goalId = _str(args, 'goalId');

        if (goalId.isEmpty) {
          return {'success': false, 'error': 'GOAL_ID_REQUIRED'};
        }

        final goals = await SecureGoalsStorageService.getGoals();
        final index = goals.indexWhere((g) => g.id == goalId);

        if (index == -1) {
          return {'success': false, 'error': 'GOAL_NOT_FOUND'};
        }

        final target = goals[index];

        if (action == 'delete_goal') {
          try {
            final tasks =
                await SecureGoalsStorageService.getGoalTasks(goalId);
            await cancelTaskReminders(tasks.map((t) => t.id));
          } catch (_) {}

          await SecureGoalsStorageService.deleteGoal(goalId);
          await _sync();

          return {'success': true, 'action': action};
        }

        final updated = target.copyWith(
          name: action == 'edit_goal'
              ? _str(args, 'name', target.name)
              : target.name,
          emoji: action == 'edit_goal'
              ? _str(args, 'emoji', target.emoji)
              : target.emoji,
          date: action == 'edit_goal'
              ? _str(args, 'date', target.date)
              : target.date,
          progress: action == 'edit_goal'
              ? _num(args, 'progress', target.progress)
              : target.progress,
          pinned: action == 'pin_goal'
              ? _bool(args, 'pinState', true)
              : target.pinned,
        );

        await SecureGoalsStorageService.updateGoal(updated);
        await DataSyncService.uploadSingleRegularGoal(updated);

        return {'success': true, 'action': action};

      case 'create_money_goal':
        final targetAmount = _num(args, 'targetAmount', 0);
        final currentAmount = _num(args, 'currentAmount', 0);

        final progress = targetAmount > 0
            ? (currentAmount / targetAmount).clamp(0.0, 1.0)
            : 0.0;

        final goal = MoneyGoalModel(
          targetAmount: targetAmount,
          currentAmount: currentAmount,
          currency: _str(args, 'currency', '₽'),
          targetDate: _str(args, 'targetDate'),
          progress: progress,
        );

        await SecureMoneyGoalsStorageService.saveGoal(goal);
        await _sync();

        return {
          'success': true,
          'action': action,
          'goalId': goal.id,
        };

      case 'edit_money_goal':
      case 'delete_money_goal':
        final goalId = _str(args, 'goalId');

        if (goalId.isEmpty) {
          return {'success': false, 'error': 'GOAL_ID_REQUIRED'};
        }

        final goals =
            await SecureMoneyGoalsStorageService.getGoals();

        final index = goals.indexWhere((g) => g.id == goalId);

        if (index == -1) {
          return {'success': false, 'error': 'GOAL_NOT_FOUND'};
        }

        final target = goals[index];

        if (action == 'delete_money_goal') {
          await SecureMoneyGoalsStorageService.deleteGoal(goalId);
          await _sync();

          return {'success': true, 'action': action};
        }

        final targetAmount =
            _num(args, 'targetAmount', target.targetAmount);

        final currentAmount =
            _num(args, 'currentAmount', target.currentAmount);

        final progress = targetAmount > 0
            ? (currentAmount / targetAmount).clamp(0.0, 1.0)
            : 0.0;

        final updated = target.copyWith(
          targetAmount: targetAmount,
          currentAmount: currentAmount,
          currency: _str(args, 'currency', target.currency),
          targetDate: _str(args, 'targetDate', target.targetDate),
          progress: _num(args, 'progress', progress),
          pinned: _bool(args, 'pinned', target.pinned),
        );

        await SecureMoneyGoalsStorageService.updateGoal(updated);
        await _sync();

        return {'success': true, 'action': action};

      case 'create_task':
      case 'edit_task':
      case 'toggle_task_completion':
      case 'delete_task':
        return await _executeGoalTaskAction(action, args);

      case 'create_planner_task':
      case 'edit_planner_task':
      case 'duplicate_planner_task':
      case 'toggle_planner_task_completion':
      case 'delete_planner_task':
        return await _executePlannerAction(action, args);

      default:
        return {
          'success': false,
          'error': 'UNSUPPORTED_ACTION',
        };
    }
  }

  Future<Map<String, dynamic>> _executeGoalTaskAction(
    String action,
    Map<String, dynamic> args,
  ) async {
    final taskId = _str(args, 'taskId');
    var goalId = _str(args, 'goalId');

    final goals = await SecureGoalsStorageService.getGoals();

    if (goalId.isEmpty && taskId.isNotEmpty) {
      for (final goal in goals) {
        final tasks =
            await SecureGoalsStorageService.getGoalTasks(goal.id);

        if (tasks.any((t) => t.id == taskId)) {
          goalId = goal.id;
          break;
        }
      }
    }

    if (goalId.isEmpty) {
      return {'success': false, 'error': 'GOAL_ID_REQUIRED'};
    }

    if (!goals.any((g) => g.id == goalId)) {
      return {'success': false, 'error': 'GOAL_NOT_FOUND'};
    }

    final tasks =
        await SecureGoalsStorageService.getGoalTasks(goalId);

    if (action == 'create_task') {
      DateTime? reminderTime;

      final reminder = _str(args, 'reminderTime');

      if (reminder.isNotEmpty) {
        reminderTime = DateTime.tryParse(reminder);
      }

      if (reminderTime == null &&
          (_str(args, 'date').isNotEmpty ||
              _str(args, 'time').isNotEmpty)) {
        final now = DateTime.now();
        final date = _parseDate(_str(args, 'date'));
        final time = _parseTime(_str(args, 'time'));

        reminderTime = DateTime(
          date?.year ?? now.year,
          date?.month ?? now.month,
          date?.day ?? now.day,
          time.hour,
          time.minute,
        );
      }

      final task = TaskModel(
        title: _str(args, 'title', '👍'),
        reminderTime: reminderTime,
        importance: _importance(args),
        goalId: goalId,
      );

      await SecureGoalsStorageService.saveGoalTask(goalId, task);

      if (reminderTime != null) {
        await TaskNotificationService.scheduleTaskReminder(
          taskId: task.id,
          taskTitle: task.title,
          reminderTime: reminderTime,
        );
      }

      await _sync();

      return {
        'success': true,
        'action': action,
        'taskId': task.id,
      };
    }

    final index = tasks.indexWhere((t) => t.id == taskId);

    if (index == -1) {
      return {'success': false, 'error': 'TASK_NOT_FOUND'};
    }

    final target = tasks[index];

    if (action == 'delete_task') {
      await TaskNotificationService.cancelTaskReminder(taskId);
      await SecureGoalsStorageService.deleteGoalTask(goalId, taskId);
      await _sync();

      return {'success': true, 'action': action};
    }

    if (action == 'edit_task') {
      DateTime? reminderTime = target.reminderTime;
      final reminder = _str(args, 'reminderTime');

      if (reminder.isNotEmpty) {
        reminderTime =
            DateTime.tryParse(reminder) ?? reminderTime;
      }

      final updated = target.copyWith(
        title: _str(args, 'title', target.title),
        importance: _importance(args, target.importance),
        reminderTime: reminderTime,
      );

      await SecureGoalsStorageService.updateGoalTask(
        goalId,
        updated,
      );

      if (!updated.isCompleted && updated.reminderTime != null) {
        await TaskNotificationService.scheduleTaskReminder(
          taskId: updated.id,
          taskTitle: updated.title,
          reminderTime: updated.reminderTime!,
        );
      } else {
        await TaskNotificationService.cancelTaskReminder(updated.id);
      }

      await _sync();

      return {'success': true, 'action': action};
    }

    if (action == 'toggle_task_completion') {
      final completed = _bool(args, 'isCompleted', true);
      final updated = target.copyWith(isCompleted: completed);

      if (completed) {
        await TaskNotificationService.cancelTaskReminder(taskId);
      } else if (updated.reminderTime != null) {
        await TaskNotificationService.scheduleTaskReminder(
          taskId: updated.id,
          taskTitle: updated.title,
          reminderTime: updated.reminderTime!,
        );
      }

      await SecureGoalsStorageService.updateGoalTask(
        goalId,
        updated,
      );

      await _sync();

      return {'success': true, 'action': action};
    }

    return {'success': false, 'error': 'UNSUPPORTED_ACTION'};
  }

  Future<Map<String, dynamic>> _executePlannerAction(
    String action,
    Map<String, dynamic> args,
  ) async {
    final taskId = _str(args, 'taskId');
    final tasks = await SecurePlannerStorageService.getTasks();

    final index = tasks.indexWhere((t) => t.id == taskId);

    if (action != 'create_planner_task' && index == -1) {
      return {'success': false, 'error': 'TASK_NOT_FOUND'};
    }

    if (action == 'create_planner_task') {
      final now = DateTime.now();

      final date = _parseDate(_str(args, 'date')) ?? now;
      final time = _parseTime(_str(args, 'time'));

      final task = PlannerTask(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: _str(args, 'title', '👍'),
        date: date,
        time: time,
        importance: _importance(args),
        completed: false,
      );

      await SecurePlannerStorageService.saveTask(task);

      await TaskNotificationService.scheduleTaskReminder(
        taskId: task.id,
        taskTitle: task.title,
        reminderTime: DateTime(
          date.year,
          date.month,
          date.day,
          time.hour,
          time.minute,
        ),
      );

      await _sync();

      return {
        'success': true,
        'action': action,
        'taskId': task.id,
      };
    }

    final target = tasks[index];

    if (action == 'delete_planner_task') {
      await TaskNotificationService.cancelTaskReminder(taskId);
      await SecurePlannerStorageService.deleteTask(taskId);
      await _sync();

      return {'success': true, 'action': action};
    }

    if (action == 'duplicate_planner_task') {
      final date = _parseDate(_str(args, 'targetDate')) ??
          target.date.add(const Duration(days: 1));

      final duplicated = PlannerTask(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: target.title,
        date: date,
        time: target.time,
        importance: target.importance,
        completed: false,
      );

      await SecurePlannerStorageService.saveTask(duplicated);

      await TaskNotificationService.scheduleTaskReminder(
        taskId: duplicated.id,
        taskTitle: duplicated.title,
        reminderTime: DateTime(
          date.year,
          date.month,
          date.day,
          duplicated.time.hour,
          duplicated.time.minute,
        ),
      );

      await _sync();

      return {
        'success': true,
        'action': action,
        'taskId': duplicated.id,
      };
    }

    if (action == 'edit_planner_task') {
      final date = _parseDate(_str(args, 'date')) ?? target.date;
      final time = _parseTime(_str(args, 'time'), target.time);

      final updated = target.copyWith(
        title: _str(args, 'title', target.title),
        date: date,
        time: time,
        importance: _importance(args, target.importance),
      );

      await SecurePlannerStorageService.updateTask(updated);

      if (!updated.completed) {
        await TaskNotificationService.scheduleTaskReminder(
          taskId: updated.id,
          taskTitle: updated.title,
          reminderTime: DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          ),
        );
      }

      await _sync();

      return {'success': true, 'action': action};
    }

    if (action == 'toggle_planner_task_completion') {
      final completed = _bool(args, 'completed', true);
      final updated = target.copyWith(completed: completed);

      if (completed) {
        await TaskNotificationService.cancelTaskReminder(taskId);
      } else {
        await TaskNotificationService.scheduleTaskReminder(
          taskId: updated.id,
          taskTitle: updated.title,
          reminderTime: DateTime(
            updated.date.year,
            updated.date.month,
            updated.date.day,
            updated.time.hour,
            updated.time.minute,
          ),
        );
      }

      await SecurePlannerStorageService.updateTask(updated);
      await _sync();

      return {'success': true, 'action': action};
    }

    return {'success': false, 'error': 'UNSUPPORTED_ACTION'};
  }
}

// this code was written by WAVES