import 'dart:async';
import 'package:wave/services/web_notifications.dart';
import 'package:wave/services/reminder_sync.dart';
import 'dart:io' show Platform;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wave/platform/os.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart' as inset;
import 'package:wave/storage/model/statistics_model.dart';
import 'package:wave/storage/local_data_bus.dart';
import 'package:wave/storage/secure.dart';
import 'package:wave/services/data_sync_service.dart';
import 'package:wave/storage/secure_goals.dart';
import 'package:wave/storage/secure_planner.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart' hide Importance;
import 'package:flutter_local_notifications/flutter_local_notifications.dart' as fln show Importance;
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:wave/storage/model/planner_model.dart';
import 'package:wave/storage/secure_statistics.dart';
import 'package:wave/storage/secure_year_wrap.dart';
import 'package:wave/widgets/ai_entry_host.dart';
import 'package:wave/widgets/priority_goal_picker.dart';
import 'package:wave/widgets/task_date_time_picker.dart';
import 'package:wave/widgets/wave_dialog.dart';
import 'package:wave/widgets/water_island.dart';
import 'package:flutter/foundation.dart';

class TaskModel {
  final String id;
  final String title;
  final DateTime? reminderTime;
  final bool isCompleted;
  final DateTime createdAt;
  final Importance? importance;
  final String? emoji;
  final String? goalId;
  final DateTime updatedAt;

  TaskModel({
    String? id,
    required this.title,
    this.reminderTime,
    this.isCompleted = false,
    DateTime? createdAt,
    this.importance,
    this.emoji,
    this.goalId,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'reminderTime': reminderTime?.toIso8601String(),
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'importance': importance?.name,
      'emoji': emoji,
      'goalId': goalId,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as String,
      title: json['title'] as String,
      reminderTime: json['reminderTime'] != null
          ? DateTime.parse(json['reminderTime'] as String)
          : null,
      isCompleted: json['isCompleted'] as bool? ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      importance: json['importance'] == null
          ? null
          : Importance.values.firstWhere(
              (e) => e.name == json['importance'],
              orElse: () => Importance.low,
            ),
      emoji: json['emoji'] as String?,
      goalId: json['goalId'] as String?,
      updatedAt: DateTime.tryParse(json['updatedAt']?.toString() ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    );
  }

  TaskModel copyWith({
    String? id,
    String? title,
    DateTime? reminderTime,
    bool? isCompleted,
    DateTime? createdAt,
    Importance? importance,
    String? emoji,
    String? goalId,
    DateTime? updatedAt,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      reminderTime: reminderTime ?? this.reminderTime,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      importance: importance ?? this.importance,
      emoji: emoji ?? this.emoji,
      goalId: goalId ?? this.goalId,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

// notifications
class TaskNotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static bool _isInitialized = false;

  static const String _channelId = 'wave_notifications';
  static final Map<int, Timer> _linuxTimers = {};

  static Future<void> initialize() async {
    if (_isInitialized || kIsWeb) {
      _isInitialized = true;
      return;
    }

    tz_data.initializeTimeZones();
    try {
      final String tzName = await _getSystemTimeZone();
      tz.setLocalLocation(tz.getLocation(tzName));
      print('The time zone has been set: $tzName');
    } catch (e) {
      print('Unable to determine time zone, leaving UTC');
    }

    const androidInit = AndroidInitializationSettings('ic_stat_name');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const linuxInit = LinuxInitializationSettings(defaultActionName: 'Open');
    const initSettings = InitializationSettings(
        android: androidInit, iOS: iosInit, linux: linuxInit);
    try {
      await _notificationsPlugin.initialize(initSettings);
    } catch (e) {
      print('Goal notifications plugin skipped: $e');
    }

    if (Platform.isAndroid) {
      final notifStatus = await Permission.notification.request();
      print('Notifications: $notifStatus');

      final exactAlarmStatus = await Permission.scheduleExactAlarm.request();
      print('Accurate alarm clocks: $exactAlarmStatus');

      final batteryOptStatus =
          await Permission.ignoreBatteryOptimizations.request();
      print('Battery optimization: $batteryOptStatus');

      final prefs = await SharedPreferences.getInstance();
      if (!prefs.containsKey('notifications_enabled')) {
        await prefs.setBool('notifications_enabled', true);
      }
      if (!prefs.containsKey('sound_enabled')) {
        await prefs.setBool('sound_enabled', true);
      }
      if (!prefs.containsKey('vibration_enabled')) {
        await prefs.setBool('vibration_enabled', true);
      }
      if (!prefs.containsKey('show_text_enabled')) {
        await prefs.setBool('show_text_enabled', true);
      }

      await _createNotificationChannel();
    }

    _isInitialized = true;
  }

  static Future<String> _getSystemTimeZone() async {
    try {
      final dynamic tzInfo = await FlutterTimezone.getLocalTimezone();

      if (tzInfo is String) {
        return tzInfo;
      }

      final String info = tzInfo.toString();

      try {
        final dynamic name = tzInfo.name;
        if (name is String && name.isNotEmpty) {
          return name;
        }
      } catch (_) {}

      final match = RegExp(r'\(([^)]+)\)').firstMatch(info);
      if (match != null && match.group(1)!.isNotEmpty) {
        return match.group(1)!;
      }
    } catch (e) {
      print('Unable to determine system time zone: $e');
    }

    final offset = DateTime.now().timeZoneOffset;
    final hours = offset.inHours;

    if (hours == 0) {
      return 'Etc/GMT';
    }

    return 'Etc/GMT${hours > 0 ? '-' : '+'}${hours.abs()}';
  }

  static Future<void> _createNotificationChannel() async {
    if (!Platform.isAndroid) return;
    final androidPlugin = _notificationsPlugin
        .resolvePlatformSpecificImplementation
            <AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin == null) return;

    final channel = AndroidNotificationChannel(
      _channelId,
      S.current.nap,
      description: S.current.uvedozad,
      importance: fln.Importance.max,
      enableVibration: true,
      playSound: true,
      enableLights: false,
    );
    await androidPlugin.createNotificationChannel(channel);
  }

  static Future<bool> _getNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('notifications_enabled') ?? true;
  }

  static Future<bool> _getSoundEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('sound_enabled') ?? true;
  }

  static Future<bool> _getVibrationEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('vibration_enabled') ?? true;
  }

  static Future<bool> _getShowTextEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('show_text_enabled') ?? true;
  }

  static Future<void> scheduleTaskReminder({
    required String taskId,
    required String taskTitle,
    required DateTime reminderTime,
  }) async {
    if (kIsWeb) {
      if (!await _getNotificationsEnabled()) return;
      await webScheduleNotification(reminderId(taskId), S.current.napozad,
          taskTitle.trim().isNotEmpty ? taskTitle : S.current.srttkst,
          reminderTime);
      return;
    }
    await initialize();

    final notificationsEnabled = await _getNotificationsEnabled();
    if (!notificationsEnabled) {
      print('Notifications are disabled in the settings.');
      return;
    }

    if (reminderTime.isBefore(DateTime.now())) {
      print('The reminder time has already passed.: $reminderTime');
      return;
    }

    final soundEnabled = await _getSoundEnabled();
    final vibrationEnabled = await _getVibrationEnabled();
    final showTextEnabled = await _getShowTextEnabled();

    final scheduledDate = tz.TZDateTime(
      tz.local,
      reminderTime.year,
      reminderTime.month,
      reminderTime.day,
      reminderTime.hour,
      reminderTime.minute,
      reminderTime.second,
    );

    if (scheduledDate.isBefore(tz.TZDateTime.now(tz.local))) {
      print('TZDateTime in the past: $scheduledDate');
      return;
    }
    final notificationBody = showTextEnabled && taskTitle.trim().isNotEmpty
        ? taskTitle
        : S.current.srttkst;

    final androidDetails = AndroidNotificationDetails(
      _channelId,
      S.current.nap,
      channelDescription: S.current.uvedozad,
      importance: fln.Importance.max,
      priority: Priority.high,
      enableVibration: vibrationEnabled,
      playSound: soundEnabled,
      enableLights: false,
      visibility: showTextEnabled
          ? NotificationVisibility.public
          : NotificationVisibility.secret,
      styleInformation:
          showTextEnabled ? BigTextStyleInformation(notificationBody) : null,
    );

    final iosDetails = DarwinNotificationDetails(
      sound: soundEnabled ? 'default' : null,
      presentAlert: true,
      presentBadge: true,
      presentSound: soundEnabled,
    );

    final details =
        NotificationDetails(android: androidDetails, iOS: iosDetails);

    _linuxTimers.remove(reminderId(taskId))?.cancel();
    try {
      await _notificationsPlugin.cancel(reminderId(taskId));
    } catch (_) {}

    if (!kIsWeb && (Platform.isLinux || Platform.isWindows)) {
      _scheduleDesktopTimer(
        taskId: taskId,
        taskTitle: taskTitle,
        reminderTime: reminderTime,
        notificationBody: notificationBody,
        details: details,
      );
      return;
    }

    try {
      await _notificationsPlugin.zonedSchedule(
        reminderId(taskId),
        S.current.napozad,
        notificationBody,
        scheduledDate,
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: taskId,
      );
      print('Notification SCHEDULED: "$taskTitle" on $scheduledDate');
    } catch (e) {
      print('zonedSchedule failed, timer fallback: $e');
      _scheduleDesktopTimer(
        taskId: taskId,
        taskTitle: taskTitle,
        reminderTime: reminderTime,
        notificationBody: notificationBody,
        details: details,
      );
    }
  }

  static void _scheduleDesktopTimer({
    required String taskId,
    required String taskTitle,
    required DateTime reminderTime,
    required String notificationBody,
    required NotificationDetails details,
  }) {
    final id = reminderId(taskId);
    _linuxTimers.remove(id)?.cancel();
    final delay = reminderTime.difference(DateTime.now());
    if (delay.isNegative) return;
    _linuxTimers[id] = Timer(delay, () {
      _linuxTimers.remove(id);
      _notificationsPlugin
          .show(id, S.current.napozad, notificationBody, details,
              payload: taskId)
          .catchError((e) => print('Desktop notification error: $e'));
    });
    print('Notification TIMER set: "$taskTitle" on $reminderTime');
  }

  static Future<void> cancelTaskReminder(String taskId) async {
    final id = reminderId(taskId);
    if (kIsWeb) return webCancelNotification(id);
    _linuxTimers.remove(id)?.cancel();
    try {
      await _notificationsPlugin.cancel(id);
    } catch (e) {
      print('cancelTaskReminder skipped: $e');
    }
    unawaited(deleteServerReminders([id]));
    print('The notification has been cancelled.: $taskId');
  }

  static Future<void> cancelAllReminders() async {
    if (kIsWeb) return webCancelAllNotifications();
    for (final t in _linuxTimers.values) {
      t.cancel();
    }
    _linuxTimers.clear();
    try {
      await _notificationsPlugin.cancelAll();
    } catch (e) {
      print('cancelAllReminders skipped: $e');
    }
    print('All notifications canceled');
  }
}

class RegularGoalPage extends StatefulWidget {
  final GoalModel goal;

  const RegularGoalPage({super.key, required this.goal});

  @override
  State<RegularGoalPage> createState() => _RegularGoalPageState();
}

class _RegularGoalPageState extends State<RegularGoalPage> {
  late GoalModel goal;
  List<TaskModel> tasks = [];
  bool _isInitialized = false;
  late ScrollController _tasksScrollController;
  bool _isCompletedCollapsed = false;
  Timer? _localDataDebounce;

  bool _isDateExpired(String dateStr) {
    try {
      final parts = dateStr.split('.');
      if (parts.length != 3) return false;
      final date = DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
      return date.isBefore(DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
      ));
    } catch (_) {
      return false;
    }
  }

  bool _isTaskExpired(TaskModel task) {
    if (task.reminderTime == null) return false;

    if (task.isCompleted) return false;

    return task.reminderTime!.isBefore(DateTime.now());
  }

  @override
  void initState() {
    super.initState();
    goal = widget.goal;
    _tasksScrollController = ScrollController();
    LocalDataBus.goalTasks.addListener(_onLocalDataChanged);
    LocalDataBus.goals.addListener(_onLocalDataChanged);

    if (goal.id.isEmpty) {
      print('ERROR: GoalModel do not have id!');
    }
    _initializeAndLoadTasks();
  }

  @override
  void dispose() {
    LocalDataBus.goalTasks.removeListener(_onLocalDataChanged);
    LocalDataBus.goals.removeListener(_onLocalDataChanged);
    _localDataDebounce?.cancel();
    _tasksScrollController.dispose();
    super.dispose();
  }

  void _onLocalDataChanged() {
    _localDataDebounce?.cancel();
    _localDataDebounce = Timer(const Duration(milliseconds: 60), () {
      if (!mounted) return;
      unawaited(_reloadFromLocalBus());
    });
  }

  Future<void> _reloadFromLocalBus() async {
    final goals = await SecureGoalsStorageService.getGoals();
    GoalModel? updated;
    for (final g in goals) {
      if (g.id == goal.id) {
        updated = g;
        break;
      }
    }
    if (updated != null && mounted) {
      setState(() => goal = updated!);
    }
    await loadTasks();
  }

  Future<void> _showPermissionIntroIfNeeded() async {
    if (kIsWeb || !Platform.isAndroid) return;
    final prefs = await SharedPreferences.getInstance();
    final shown = prefs.getBool('permission_intro_shown') ?? false;
    if (shown) return;
    if (!mounted) return;

    await showWaveDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext);
        final isDark = theme.brightness == Brightness.dark;
        return WaveDialog(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.of(context).permIntroTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(dialogContext).size.height * 0.45,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).permIntroDesc,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.35,
                          color: theme.textTheme.bodyMedium?.color,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text('1. ${S.of(context).permIntroNotif}'),
                      const SizedBox(height: 8),
                      Text('2. ${S.of(context).permIntroAlarm}'),
                      const SizedBox(height: 8),
                      Text('3. ${S.of(context).permIntroBattery}'),
                      const SizedBox(height: 12),
                      Text(
                        S.of(context).permIntroFooter,
                        style: TextStyle(
                          fontSize: 13,
                          color: theme.hintColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              WaveDialogButton(
                label: S.of(context).permIntroOk,
                height: 46,
                filled: true,
                onPressed: () => Navigator.pop(dialogContext),
              ),
            ],
          ),
        );
      },
    );

    await prefs.setBool('permission_intro_shown', true);
  }

  Future<void> _initializeAndLoadTasks() async {
    try {
      await loadTasks();
    } catch (e) {
      print('Error during initialization: $e');
    }
    if (mounted) {
      setState(() => _isInitialized = true);
    }
    unawaited(() async {
      try {
        await _showPermissionIntroIfNeeded();
        await TaskNotificationService.initialize();
      } catch (e) {
        print('Error during initialization: $e');
      }
    }());
  }

  Future<void> loadTasks() async {
    try {
      final loadedTasks =
          await SecureGoalsStorageService.getGoalTasks(goal.id);
      loadedTasks.sort((a, b) {
        if (a.reminderTime == null && b.reminderTime == null) {
          return 0;
        }

        if (a.reminderTime == null) {
          return 1;
        }

        if (b.reminderTime == null) {
          return -1;
        }

        return a.reminderTime!.compareTo(b.reminderTime!);
      });

      if (!mounted) return;

      setState(() {
        tasks = loadedTasks;
      });

      final done = <String, DateTime?>{};
      for (final task in loadedTasks) {
        if (task.reminderTime != null && !task.isCompleted) {
          unawaited(
            TaskNotificationService.scheduleTaskReminder(
              taskId: task.id,
              taskTitle: task.title,
              reminderTime: task.reminderTime!,
            ).catchError((e) => print('Failed to schedule reminder: $e')),
          );
        } else if (task.isCompleted) {
          done[task.id] = task.reminderTime;
        }
      }
      unawaited(cancelDoneReminders(done)
          .catchError((e) => print('Failed to cancel reminders: $e')));
    } catch (e) {
      print('Error loading tasks: $e');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).err)),
        );
      }
    }
  }

  String _formatReminderTime(TaskModel task) {
    if (task.reminderTime == null) return S.of(context).bznp;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(Duration(days: 1));
    final reminderDate = DateTime(
      task.reminderTime!.year,
      task.reminderTime!.month,
      task.reminderTime!.day,
    );

    final time =
        '${task.reminderTime!.hour.toString().padLeft(2, '0')}:${task.reminderTime!.minute.toString().padLeft(2, '0')}';

    if (reminderDate == today) {
      return '${S.of(context).tdy} $time';
    } else if (reminderDate == tomorrow) {
      return '${S.of(context).tmrw} $time';
    } else {
      return '${reminderDate.day.toString().padLeft(2, '0')}.'
    '${reminderDate.month.toString().padLeft(2, '0')} $time';
    }
  }

  void increaseProgress() async {
    if (goal.progress < 1.0) {
      final wasDone = goal.progress >= 1.0;
      if (!mounted) return;
      setState(() {
        goal = goal.copyWith(
          progress: (goal.progress + 0.01).clamp(0.0, 1.0),
        );
      });
      try {
        await SecureGoalsStorageService.updateGoal(goal);
        if (!wasDone && goal.progress >= 1.0) {
          await SecureYearWrapStorage.recordGoalCompleted();
        }
      } catch (e) {
        print('Error updating goal: $e');
      }
    }
  }

  void decreaseProgress() async {
    if (goal.progress > 0.0) {
      if (!mounted) return;
      setState(() {
        goal = goal.copyWith(
          progress: (goal.progress - 0.01).clamp(0.0, 1.0),
        );
      });
      try {
        await SecureGoalsStorageService.updateGoal(goal);
      } catch (e) {
        print('Error updating goal: $e');
      }
    }
  }

  void addTask() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return _AddGoalTaskSheet(
          initialGoalId: goal.id,
          onAddTask: (title, reminderTime, importance, emoji, goalId) async {
            final targetGoalId = goalId ?? goal.id;
            if (targetGoalId.isEmpty) {
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(S.of(context).err)),
                );
              }
              return;
            }
            final newTask = TaskModel(
              title: title,
              reminderTime: reminderTime,
              importance: importance,
              emoji: emoji,
              goalId: targetGoalId,
            );
            try {
              await SecureGoalsStorageService.saveGoalTask(
                targetGoalId,
                newTask,
              );
              if (!mounted) return;
              if (reminderTime != null) {
                try {
                  await TaskNotificationService.scheduleTaskReminder(
                    taskId: newTask.id,
                    taskTitle: newTask.title,
                    reminderTime: reminderTime,
                  );
                } catch (e) {
                  print('Failed to schedule reminder: $e');
                }
              }
              if (!mounted) return;
              await loadTasks();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(S.of(context).add)),
              );
            } catch (e) {
              print('Error adding task: $e');
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(S.of(context).err)),
                );
              }
            }
          },
        );
      },
    );
  }

  void openEditTaskSheet(int index) {
    if (index >= tasks.length) return;
    final task = tasks[index];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return _AddGoalTaskSheet(
          initialGoalId: goal.id,
          existingTask: task,
          onAddTask: (title, reminderTime, importance, emoji, goalId) async {
            if (goalId == null) {
              await _moveTaskToPlanner(task, title, reminderTime, importance);
              return;
            }
            final targetGoalId = goalId;
            final updated = task.copyWith(
              title: title,
              reminderTime: reminderTime,
              importance: importance,
              emoji: emoji,
              goalId: targetGoalId,
            );
            try {
              if (updated.isCompleted) {
                await TaskNotificationService.cancelTaskReminder(updated.id);
              } else if (reminderTime != null) {
                try {
                  await TaskNotificationService.scheduleTaskReminder(
                    taskId: updated.id,
                    taskTitle: updated.title,
                    reminderTime: reminderTime,
                  );
                } catch (e) {
                  print('Failed to schedule reminder: $e');
                }
              } else {
                await TaskNotificationService.cancelTaskReminder(updated.id);
              }

              await DataSyncService.moveGoalTask(
                fromGoalId: goal.id,
                toGoalId: targetGoalId,
                task: updated,
              );
              if (!mounted) return;
              await loadTasks();
            } catch (e) {
              print('Error updating task: $e');
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(S.of(context).err)),
                );
              }
            }
          },
        );
      },
    );
  }

  Future<void> _moveTaskToPlanner(
    TaskModel task,
    String title,
    DateTime? reminderTime,
    Importance? importance,
  ) async {
    final when = reminderTime ?? DateTime.now();
    final plannerTask = PlannerTask(
      id: task.id,
      title: title,
      date: DateTime(when.year, when.month, when.day),
      time: TimeOfDay.fromDateTime(when),
      importance: importance,
      completed: task.isCompleted,
    );
    try {
      await SecureGoalsStorageService.deleteGoalTask(goal.id, task.id);
      await SecurePlannerStorageService.saveTask(plannerTask);
      if (!task.isCompleted) {
        try {
          await TaskNotificationService.scheduleTaskReminder(
            taskId: plannerTask.id,
            taskTitle: plannerTask.title,
            reminderTime: when,
          );
        } catch (e) {
          print('Failed to schedule reminder: $e');
        }
      } else {
        await TaskNotificationService.cancelTaskReminder(task.id);
      }
      if (!mounted) return;
      await loadTasks();
    } catch (e) {
      print('Error moving task to planner: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).err)),
        );
      }
    }
  }

  void _shareTask(TaskModel task) {

    String dateTimeStr = '';
    if (task.reminderTime != null) {
      final d = task.reminderTime!;
      final dateStr =
          '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';
      final timeStr =
          '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
      dateTimeStr = '\n${S.of(context).dat} $dateStr\n${S.of(context).vrem} $timeStr';
    }

    final text = S.of(context).zadach;

    unawaited(shareWaveText(text));
  }

  Future<void> _showTaskMenu({
    required BuildContext context,
    required Offset globalPosition,
    required int index,
  }) async {
    if (index >= tasks.length) return;
    final task = tasks[index];
    final selected = await showMenu(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(34),
      ),
      position: RelativeRect.fromLTRB(
        globalPosition.dx,
        globalPosition.dy,
        globalPosition.dx,
        globalPosition.dy,
      ),
      items: [
        PopupMenuItem(
          value: 'edit',
          child: Text(
            S.of(context).izmen,
            style: const TextStyle(fontSize: 16),
          ),
        ),
        PopupMenuItem(
          value: 'duplicate',
          child: Text(
            S.of(context).dup,
            style: const TextStyle(fontSize: 16),
          ),
        ),
        PopupMenuItem(
          value: 'duptonextday',
          child: Text(
            S.of(context).duptond,
            style: const TextStyle(fontSize: 16),
          ),
        ),
        PopupMenuItem(
          value: 'share',
          child: Text(
            S.of(context).pod,
            style: const TextStyle(fontSize: 16),
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Text(
            S.of(context).udalit,
            style: const TextStyle(fontSize: 16, color: Colors.red),
          ),
        ),
      ],
    );

    if (!context.mounted) return;

    if (selected == 'edit') {
      openEditTaskSheet(index);
    } else if (selected == 'duplicate') {
      await _duplicateTask(index, toNextDay: false);
    } else if (selected == 'duptonextday') {
      await _duplicateTask(index, toNextDay: true);
    } else if (selected == 'share') {
      _shareTask(task);
    } else if (selected == 'delete') {
      deleteTask(index);
    }
  }

  void toggleTaskCompletion(int index) async {
    if (index >= tasks.length) {
      print('ERROR: index $index out of range');
      return;
    }
    final task = tasks[index];
    final updated = task.copyWith(
      isCompleted: !task.isCompleted,
      updatedAt: DateTime.now(),
    );
    if (!mounted) return;
    setState(() {
      tasks[index] = updated;
    });
    try {
      await SecureGoalsStorageService.updateGoalTask(goal.id, updated);
    } catch (e) {
      print('Error toggling task completion: $e');
      return;
    }
    unawaited(() async {
      try {
        if (updated.isCompleted) {
          await TaskNotificationService.cancelTaskReminder(task.id);
          await SecureYearWrapStorage.recordTaskCompleted();
        } else if (task.reminderTime != null) {
          await TaskNotificationService.scheduleTaskReminder(
            taskId: task.id,
            taskTitle: task.title,
            reminderTime: task.reminderTime!,
          );
        }
      } catch (e) {
        print('Failed to update reminder: $e');
      }
    }());
  }

  void deleteTask(int index) async {
    if (index >= tasks.length) {
      print('ERROR: index $index out of range');
      return;
    }
    final taskId = tasks[index].id;
    try {
      await TaskNotificationService.cancelTaskReminder(taskId);
      if (!mounted) return;
      setState(() {
        tasks.removeAt(index);
      });
      await SecureGoalsStorageService.deleteGoalTask(goal.id, taskId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).delete)),
        );
      }
    } catch (e) {
      print('Error deleting task: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).err)),
        );
      }
    }
  }

  Future<void> _duplicateTask(int index, {required bool toNextDay}) async {
    if (index >= tasks.length) return;
    final task = tasks[index];

    DateTime? newReminderTime = task.reminderTime;
    if (toNextDay && newReminderTime != null) {
      newReminderTime = newReminderTime.add(const Duration(days: 1));
    }

    final duplicatedTask = task.copyWith(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      reminderTime: newReminderTime,
      isCompleted: false,
    );

    try {
      await SecureGoalsStorageService.saveGoalTask(goal.id, duplicatedTask);
      if (newReminderTime != null) {
        await TaskNotificationService.scheduleTaskReminder(
          taskId: duplicatedTask.id,
          taskTitle: duplicatedTask.title,
          reminderTime: newReminderTime,
        );
      }
      await loadTasks();
    } catch (e) {
      print('Error duplicating task: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).err)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDone = goal.progress >= 1.0;
    final activeTasks = tasks.where((t) => !t.isCompleted).length;
    final completedTasks = tasks.where((t) => t.isCompleted).length;
    final tipFp =
        'g_${goal.id}_${(goal.progress * 20).round()}_${activeTasks}_$completedTasks';
    return AiEntryHost(
      currentGoalId: goal.id,
      uiScreen: 'goal',
      tipScopeKey: 'goal_${goal.id}',
      tipFingerprint: tipFp,
      tipContext: {
        'currentGoalId': goal.id,
        'uiScreen': 'goal',
        'goals': [goal.toJson()],
        'tasks': tasks.map((t) => t.toJson()).toList(),
      },
      appBarBuilder: (context, aiActions) => AppBar(actions: aiActions),
      body: !_isInitialized
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    constraints: const BoxConstraints(minHeight: 160),
                    padding: const EdgeInsets.only(left: 30, right: 30),
                    decoration: inset.BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(34),
                      boxShadow: [
                        inset.BoxShadow(
                          color: Theme.of(context).shadowColor,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                          inset: true,
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 5),
                              Text(
                                goal.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  decoration: isDone
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                              Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: decreaseProgress,
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color:
                                            Theme.of(context).cardColor,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Theme.of(context)
                                                .shadowColor,
                                            blurRadius: 6,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: const Center(
                                        child: Text(
                                          '−',
                                          style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius:
                                          BorderRadius.circular(20),
                                      child: LinearProgressIndicator(
                                        value: goal.progress,
                                        minHeight: 6,
                                        backgroundColor:
                                            Colors.grey.withOpacity(0.2),
                                        valueColor:
                                            const AlwaysStoppedAnimation
                                                <Color>(
                                          Colors.blue,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  GestureDetector(
                                    onTap: increaseProgress,
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color:
                                            Theme.of(context).cardColor,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Theme.of(context)
                                                .shadowColor,
                                            blurRadius: 6,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: const Center(
                                        child: Text(
                                          '+',
                                          style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '${(goal.progress * 100).toStringAsFixed(0)}%',
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(
                                          255, 110, 110, 110),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  const Text(
                                    "•",
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(
                                          255, 110, 110, 110),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    S.of(context).dd,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: _isDateExpired(goal.date)
                                          ? Colors.red
                                          : const Color.fromARGB(
                                              255, 110, 110, 110),
                                    ),
                                  ),
                                  Text(
                                    goal.date,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: _isDateExpired(goal.date)
                                          ? Colors.red
                                          : const Color.fromARGB(
                                              255, 110, 110, 110),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    constraints: const BoxConstraints(maxHeight: 500),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 15),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(34),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context).shadowColor,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          S.of(context).zad,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Divider(
                          color: Colors.grey.withOpacity(0.3),
                          thickness: 1,
                          height: 25,
                        ),
                        Expanded(
                          child: tasks.isEmpty
                              ? _buildEmptyState()
                              : _buildTasksList(),
                        ),
                        const SizedBox(height: 10),
                        WaveDialogButton(
                          label: S.of(context).dob,
                          filled: true,
                          onPressed: addTask,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            S.of(context).nz,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 110, 110, 110),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            S.of(context).dobpz,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Color.fromARGB(255, 110, 110, 110),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTasksList() {
    final activeTasks = tasks.where((t) => !t.isCompleted).toList();
    final completedTasks = tasks.where((t) => t.isCompleted).toList();
    final sortedTasks = [...activeTasks, ...completedTasks];

    return RawScrollbar(
      controller: _tasksScrollController,
      thumbVisibility: true,
      thickness: 6,
      radius: const Radius.circular(10),
      child: ListView.builder(
        controller: _tasksScrollController,
        itemCount: sortedTasks.length,
        itemBuilder: (context, index) {
          final task = sortedTasks[index];
          final originalIndex = tasks.indexOf(task);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildTaskCard(task, originalIndex),
          );
        },
      ),
    );
  }

  Widget _buildTaskCard(TaskModel task, int index) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    
    return GestureDetector(
      onLongPressStart: (details) => _showTaskMenu(
        context: context,
        globalPosition: details.globalPosition,
        index: index,
      ),
      onSecondaryTapDown: (details) => _showTaskMenu(
        context: context,
        globalPosition: details.globalPosition,
        index: index,
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(34),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [Colors.white.withOpacity(0.12), Colors.white.withOpacity(0.03)]
                : [Colors.white.withOpacity(0.8), Colors.white.withOpacity(0.4)],
          ),
          border: Border.all(
            color: Colors.white.withOpacity(isDark ? 0.18 : 0.6),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                toggleTaskCompletion(index);
                if (!task.isCompleted) {
                  unawaited(_checkStreakAndShowIsland(context));
                }
              },
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: Container(
                width: 55,
                height: 55,
                decoration: inset.BoxDecoration(
                  shape: BoxShape.circle,
                  color: task.isCompleted ? const Color(0xFF008CFF) : isDark
                      ? Colors.grey
                      : Colors.white,
                  boxShadow: [
                    inset.BoxShadow(
                      color: task.isCompleted 
                          ? Colors.blue.shade700 
                          : Colors.black.withOpacity(0.15),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                      inset: true, 
                    ),
                  ],
                ),
                child: task.isCompleted
                    ? const Icon(Icons.check, color: Colors.white, size: 35)
                    : null,
              ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: task.isCompleted ? Colors.grey : onSurface,
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  Text(
                    _formatReminderTime(task),
                    style: TextStyle(
                      fontSize: 15,
                      color: _isTaskExpired(task)
                          ? Colors.red
                          : const Color.fromARGB(255, 110, 110, 110),
                    ),
                  ),
                ],
              ),
            ),
            if (task.importance != null)
              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _importanceColor(task.importance!),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _checkStreakAndShowIsland(BuildContext context) async {
    final hasSubscription = await _hasActiveSubscription();
    if (!hasSubscription) {
      return;
    }
    final stats = await SecureStatisticsStorageService.getStats();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    bool alreadyFinishedToday = false;
    if (stats.lastCompletedDay != null) {
      final lastDay = DateTime(
        stats.lastCompletedDay!.year,
        stats.lastCompletedDay!.month,
        stats.lastCompletedDay!.day,
      );
      if (lastDay.isAtSameMomentAs(today)) {
        alreadyFinishedToday = true;
      }
    }

    if (!alreadyFinishedToday) {
      final oldStreak = stats.streakDays;
      final newStreak = oldStreak + 1;

      await SecureStatisticsStorageService.saveStats(
        StatisticsModel(
          streakDays: newStreak,
          lastCompletedDay: now,
        ),
      );

      if (context.mounted) {
        DynamicIslandStreak.show(
          context,
          oldStreak: oldStreak,
          newStreak: newStreak,
        );
      }
    }
  }
  Future<bool> _hasActiveSubscription() async {
    bool isSubscribed = await SecureStorageService.isSubscribed();

    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId != null) {
      try {
        final profileData = await Supabase.instance.client
            .from('profiles')
            .select('is_subscribed')
            .eq('id', userId)
            .maybeSingle()
            .timeout(const Duration(seconds: 3));
            
        if (profileData != null) {
          isSubscribed = profileData['is_subscribed'] ?? false;
          await SecureStorageService.setSubscribed(isSubscribed);
        }
      } catch (e) {
        print('[Subscription Check Error] $e');
      }
    }
    
    return isSubscribed;
  }
}

class _AddGoalTaskSheet extends StatefulWidget {
  final String initialGoalId;
  final TaskModel? existingTask;
  final Function(
    String title,
    DateTime? reminderTime,
    Importance? importance,
    String? emoji,
    String? goalId,
  ) onAddTask;

  const _AddGoalTaskSheet({
    required this.initialGoalId,
    this.existingTask,
    required this.onAddTask,
  });

  @override
  State<_AddGoalTaskSheet> createState() => _AddGoalTaskSheetState();
}

class _AddGoalTaskSheetState extends State<_AddGoalTaskSheet> {
  final TextEditingController _titleController = TextEditingController();
  DateTime? _selectedReminderTime;
  Importance? _selectedImportance;
  List<GoalModel> _goals = [];
  String? _selectedGoalId;
  bool _isFormValid = false;
  bool _allowPastDates = false;

  bool get _isEditing => widget.existingTask != null;

  @override
  void initState() {
    super.initState();
    _selectedGoalId = widget.existingTask?.goalId ?? widget.initialGoalId;
    if (widget.existingTask != null) {
      final task = widget.existingTask!;
      _titleController.text = task.title;
      _selectedReminderTime = task.reminderTime;
      _selectedImportance = task.importance;
      _isFormValid = task.title.trim().isNotEmpty;
      final reminder = task.reminderTime;
      if (reminder != null) {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        _allowPastDates = reminder.isBefore(today);
      }
    }
    _titleController.addListener(_updateFormValidity);
    _loadGoals();
  }

  Future<void> _loadGoals() async {
    final goals = await SecureGoalsStorageService.getGoals();
    if (!mounted) return;
    setState(() {
      _goals = goals;
    });
  }

  @override
  void dispose() {
    _titleController.removeListener(_updateFormValidity);
    _titleController.dispose();
    super.dispose();
  }

  void _updateFormValidity() {
    setState(() {
      _isFormValid = _titleController.text.trim().isNotEmpty;
    });
  }

  Future<void> _submit() async {
    if (_titleController.text.trim().isEmpty) return;

    String? emoji;
    if (_selectedGoalId != null) {
      final match = _goals.where((g) => g.id == _selectedGoalId);
      if (match.isNotEmpty) {
        emoji = match.first.emoji;
      }
    }

    widget.onAddTask(
      _titleController.text.trim(),
      _selectedReminderTime,
      _selectedImportance,
      emoji,
      _selectedGoalId,
    );

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;
    final headerText = _isEditing
        ? S.of(context).izmenzad
        : S.of(context).nvzad;
    final buttonText = _isEditing
        ? S.of(context).sox
        : S.of(context).dob;

    return Padding(
      padding: EdgeInsets.only(
        left: 5,
        right: 5,
        bottom: MediaQuery.of(context).viewInsets.bottom + 5,
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(44),
          border: Border.all(
            color: Colors.grey.withOpacity(0.4),
            width: 1,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                headerText,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: onSurface,
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                style: TextStyle(color: onSurface),
                decoration: InputDecoration(
                  hintText: S.of(context).nzzad,
                  hintStyle: const TextStyle(
                    color: Color.fromARGB(255, 110, 110, 110),
                    overflow: TextOverflow.ellipsis,
                    fontSize: 18,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(
                      color: Colors.grey.withOpacity(0.4),
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                    borderSide: BorderSide(
                      color: Colors.grey.withOpacity(0.4),
                      width: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TaskDateTimePicker(
                initialDate: _selectedReminderTime ?? DateTime.now(),
                initialTime: _selectedReminderTime != null
                    ? TimeOfDay.fromDateTime(_selectedReminderTime!)
                    : TimeOfDay.now(),
                allowPastDates: _allowPastDates,
                notifyOnInit: _selectedReminderTime != null,
                commitOnOpen: true,
                placeholder: S.of(context).vvnap,
                onChanged: (value) {
                  setState(() => _selectedReminderTime = value);
                },
              ),
              const SizedBox(height: 18),
              PriorityGoalPicker(
                selectedImportance: _selectedImportance,
                onImportanceChanged: (value) {
                  setState(() => _selectedImportance = value);
                },
                goals: _goals,
                selectedGoalId: _selectedGoalId,
                onGoalChanged: (value) {
                  setState(() => _selectedGoalId = value);
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: WaveDialogButton(
                  label: buttonText,
                  filled: true,
                  onPressed: _isFormValid ? _submit : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Color _importanceColor(Importance importance) {
  switch (importance) {
    case Importance.high:
      return Colors.red;
    case Importance.medium:
      return Colors.orange;
    case Importance.low:
      return Colors.green;
  }
}

// this code was written by WAVES