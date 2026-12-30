import 'dart:ui';
import 'package:flutter/services.dart';
import 'package:wave/services/web_notifications.dart';
import 'package:wave/services/reminder_sync.dart';
import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart' hide Importance;
import 'package:flutter_local_notifications/flutter_local_notifications.dart' as fln show Importance;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wave/platform/os.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;
import 'package:wave/generated/l10n.dart';
import 'package:wave/pages/homepage.dart';
import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart';
import 'package:wave/widgets/subscription_bottom_sheet.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:wave/storage/model/planner_model.dart';
import 'package:wave/storage/model/statistics_model.dart';
import 'package:wave/storage/local_data_bus.dart';
import 'package:wave/storage/secure.dart';
import 'package:wave/services/data_sync_service.dart';
import 'package:wave/storage/secure_goals.dart';
import 'package:wave/storage/secure_planner.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart' as inset;
import 'package:wave/storage/secure_statistics.dart';
import 'package:wave/storage/secure_year_wrap.dart';
import 'package:wave/widgets/priority_goal_picker.dart';
import 'package:wave/widgets/task_date_time_picker.dart';
import 'package:wave/widgets/water_island.dart';
import 'package:wave/widgets/wave_dialog.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/cupertino.dart';

export 'package:wave/widgets/task_date_time_picker.dart';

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
      print('Planner notifications plugin skipped: $e');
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

class PlannerPage extends StatefulWidget {
  const PlannerPage({super.key});

  @override
  State<PlannerPage> createState() => PlannerPageState();
}

class PlannerPageState extends State<PlannerPage> {
  final Set<Importance> _activeFilters = {};
  List<PlannerTask> _tasks = [];
  List<TaskModel> _goalTasks = [];
  late DateTime _weekStart;
  bool _isInitialized = false;
  bool _isPastCollapsed = false;
  Timer? _dayBoundaryTimer;
  Timer? _localDataDebounce;

  @override
  void initState() {
    super.initState();
    _weekStart = _mondayOf(DateTime.now());
    LocalDataBus.planner.addListener(_onLocalDataChanged);
    LocalDataBus.goalTasks.addListener(_onLocalDataChanged);
    _initializeAndLoadTasks();
    _scheduleDayBoundaryRefresh();
  }

  @override
  void dispose() {
    LocalDataBus.planner.removeListener(_onLocalDataChanged);
    LocalDataBus.goalTasks.removeListener(_onLocalDataChanged);
    _localDataDebounce?.cancel();
    _dayBoundaryTimer?.cancel();
    super.dispose();
  }

  void _onLocalDataChanged() {
    _localDataDebounce?.cancel();
    _localDataDebounce = Timer(const Duration(milliseconds: 60), () {
      if (mounted) unawaited(_reloadTasksUiOnly());
    });
  }

  Future<void> refresh() async {
    await _loadTasks();
  }

  Future<void> _reloadTasksUiOnly() async {
    final plannerTasks = await SecurePlannerStorageService.getTasks();
    final goals = await SecureGoalsStorageService.getGoals();
    final goalTasks = <TaskModel>[];
    for (final goal in goals) {
      final list = await SecureGoalsStorageService.getGoalTasks(goal.id);
      for (final task in list) {
        goalTasks.add(
          task.copyWith(
            goalId: goal.id,
            emoji: goal.emoji,
          ),
        );
      }
    }
    if (!mounted) return;
    setState(() {
      _tasks = plannerTasks;
      _goalTasks = goalTasks;
    });
  }

  DateTime get _minAllowedWeekStart =>
      _mondayOf(DateTime.now()).subtract(const Duration(days: 7));

  Future<void> _showPermissionIntroIfNeeded() async {
    if (kIsWeb || !Platform.isAndroid) return;
    final prefs = await SharedPreferences.getInstance();
    final shown = prefs.getBool('permission_intro_shown_planner') ?? false;
    if (shown) return;
    if (!mounted) return;

    await showWaveDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext);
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

    await prefs.setBool('permission_intro_shown_planner', true);
  }

  Future<void> _initializeAndLoadTasks() async {
    try {
      await _reloadTasksUiOnly();
      final prefs = await SharedPreferences.getInstance();
      final savedPastCollapsed = prefs.getBool('is_past_collapsed') ?? false;
      if (mounted) {
        setState(() {
          _isPastCollapsed = savedPastCollapsed;
          _isInitialized = true;
        });
      }
    } catch (e) {
      print('Error during initialization: $e');
      if (mounted) {
        setState(() => _isInitialized = true);
      }
    }

    unawaited(_finishPlannerSetup());
  }

  Future<void> _finishPlannerSetup() async {
    try {
      await _showPermissionIntroIfNeeded();
      await TaskNotificationService.initialize();
    } catch (e) {
      print('Error during initialization: $e');
    }
    try {
      await _loadTasks();
    } catch (e) {
      print('Error during initialization: $e');
    }
  }

  void _scheduleDayBoundaryRefresh() {
    _dayBoundaryTimer?.cancel();

    final now = DateTime.now();
    DateTime nextBoundary;

    if (now.hour < 22) {
      nextBoundary = DateTime(now.year, now.month, now.day, 22);
    } else {
      nextBoundary = DateTime(now.year, now.month, now.day)
          .add(const Duration(days: 1));
    }

    _dayBoundaryTimer = Timer(
      nextBoundary.difference(now),
      () {
        if (!mounted) return;

        setState(() {});
        _scheduleDayBoundaryRefresh();
      },
    );
  }

  bool _shouldHighlightPlannerTask(PlannerTask task) {
    final now = DateTime.now();

    return now.hour >= 22 &&
        !task.completed &&
        _dateOnly(task.date) == _dateOnly(now);
  }

  bool _shouldHighlightGoalTask(TaskModel task) {
    final now = DateTime.now();

    if (task.reminderTime == null) return false;

    return now.hour >= 22 &&
        !task.isCompleted &&
        _dateOnly(task.reminderTime!) == _dateOnly(now);
  }

  bool _isOverdueTask(dynamic item, DateTime today) {
    final task = item['task'];

    final date = item['type'] == 'planner'
        ? _dateOnly((task as PlannerTask).date)
        : _dateOnly((task as TaskModel).reminderTime!);

    final completed = item['type'] == 'planner'
        ? (task as PlannerTask).completed
        : (task as TaskModel).isCompleted;

    return date.isBefore(today) && !completed;
  }

  Map<DateTime, List<dynamic>> _groupedOverdueTasks() {
    final today = _dateOnly(DateTime.now());
    final allTasks = <dynamic>[
      ..._tasks.map((task) => {'type': 'planner', 'task': task}),
      ..._goalTasks
          .where((task) => task.reminderTime != null)
          .map((task) => {'type': 'goal', 'task': task}),
    ];

    final overdue = allTasks
        .where((item) => _isOverdueTask(item, today))
        .toList();

    overdue.sort((a, b) {
      return _fullDateTime(a).compareTo(_fullDateTime(b));
    });

    final grouped = <DateTime, List<dynamic>>{};

    for (final item in overdue) {
      final task = item['task'];

      final date = item['type'] == 'planner'
          ? _dateOnly((task as PlannerTask).date)
          : _dateOnly((task as TaskModel).reminderTime!);

      grouped.putIfAbsent(date, () => []);
      grouped[date]!.add(item);
    }

    return grouped;
  }

  void _openOverdueTasksSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final grouped = _groupedOverdueTasks();
            final dates = grouped.keys.toList()..sort();

            final count = grouped.values.fold<int>(
              0,
              (sum, tasks) => sum + tasks.length,
            );

            return Padding(
              padding: EdgeInsets.only(
                left: 5,
                right: 5,
                bottom: MediaQuery.of(context).viewInsets.bottom + 5,
              ),
              child: SafeArea(
                top: false,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.78,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(44),
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.4),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                S.of(context).unfinishedTasks,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                            Text(
                              '$count',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurface
                                    .withOpacity(0.45),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: count == 0
                            ? Center(
                                child: Text(
                                  S.of(context).noUnfinishedTasks,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withOpacity(0.5),
                                  ),
                                ),
                              )
                            : ListView(
                                padding: const EdgeInsets.fromLTRB(
                                  20, 8, 20, 50,
                                ),
                                children: [
                                for (final date in dates) ...[
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 14,
                                      bottom: 10,
                                    ),
                                    child: Text(
                                      _dayLabel(date, context),
                                      style: TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface,
                                      ),
                                    ),
                                  ),
                                  for (final item in grouped[date]!)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 10,
                                      ),
                                      child: item['type'] == 'planner'
                                          ? TaskTile(
                                              task: item['task'] as PlannerTask,
                                              onToggle: () async {
                                                await _toggleCompleted(
                                                  item['task'] as PlannerTask,
                                                );
                                                if (mounted) {
                                                  setSheetState(() {});
                                                }
                                              },
                                              onDelete: () async {
                                                await _deleteTask(
                                                  (item['task'] as PlannerTask).id,
                                                );
                                                if (mounted) {
                                                  setSheetState(() {});
                                                }
                                              },
                                              onLongPressStart: (details) async {
                                                await _showTaskMenu(
                                                  context: this.context,
                                                  globalPosition:
                                                      details.globalPosition,
                                                  task: item['task'] as PlannerTask,
                                                );
                                                if (mounted) {
                                                  setSheetState(() {});
                                                }
                                              },
                                            )
                                          : GoalTaskTile(
                                              task: item['task'] as TaskModel,
                                              onToggle: () async {
                                                await _toggleGoalTask(item['task'] as TaskModel);
                                                if (mounted) {
                                                  setSheetState(() {});
                                                }
                                              },
                                              onLongPressStart: (details) async {
                                                await _showGoalTaskMenu(
                                                  context: this.context,
                                                  globalPosition:
                                                      details.globalPosition,
                                                  task: item['task'] as TaskModel,
                                                );
                                                if (mounted) {
                                                  setSheetState(() {});
                                                }
                                              },
                                            ),
                                    ),
                                ],
                              ],
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _loadTasks() async {
    _tasks = await SecurePlannerStorageService.getTasks();
    final goals = await SecureGoalsStorageService.getGoals();
    final goalTaskLists = <String, List<TaskModel>>{};
    for (final goal in goals) {
      goalTaskLists[goal.id] = await SecureGoalsStorageService.getGoalTasks(goal.id);
    }

    unawaited(() async {
      try {
        await webEnsurePushKey().timeout(const Duration(seconds: 4));
        await migrateReminderIds([
          ..._tasks.map((t) => t.id),
          for (final list in goalTaskLists.values) ...list.map((t) => t.id),
        ]).timeout(const Duration(seconds: 4));
      } catch (e) {
        print('Reminder migration error: $e');
      }
    }());

    final done = <String, DateTime?>{};
    _goalTasks = [];
    for (final goal in goals) {
      for (final task in goalTaskLists[goal.id] ?? const <TaskModel>[]) {
        if (task.isCompleted) {
          done[task.id] = task.reminderTime;
        }
        _goalTasks.add(
          task.copyWith(
            goalId: goal.id,
            emoji: goal.emoji,
          ),
        );
      }
    }
    for (final task in _tasks) {
      final when = DateTime(task.date.year, task.date.month, task.date.day,
          task.time.hour, task.time.minute);
      if (task.completed) done[task.id] = when;
    }

    unawaited(() async {
      for (final task in List<PlannerTask>.from(_tasks)) {
        if (task.completed) continue;
        final when = DateTime(task.date.year, task.date.month, task.date.day,
            task.time.hour, task.time.minute);
        try {
          await TaskNotificationService.scheduleTaskReminder(
            taskId: task.id,
            taskTitle: task.title,
            reminderTime: when,
          );
        } catch (e) {
          print('Failed to schedule reminder: $e');
        }
      }
      for (final task in List<TaskModel>.from(_goalTasks)) {
        if (task.isCompleted || task.reminderTime == null) continue;
        try {
          await TaskNotificationService.scheduleTaskReminder(
            taskId: task.id,
            taskTitle: task.title,
            reminderTime: task.reminderTime!,
          );
        } catch (e) {
          print('Failed to schedule reminder: $e');
        }
      }
    }());

    unawaited(
      cancelDoneReminders(done).catchError((e) {
        print('Failed to cancel reminders: $e');
      }),
    );

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _saveTask(PlannerTask task) async {
    await SecurePlannerStorageService.saveTask(task);

    try {
      await TaskNotificationService.scheduleTaskReminder(
        taskId: task.id,
        taskTitle: task.title,
        reminderTime: DateTime(
          task.date.year,
          task.date.month,
          task.date.day,
          task.time.hour,
          task.time.minute,
        ),
      );
    } catch (e) {
      print('Failed to schedule reminder: $e');
    }

    await _loadTasks();
  }

  Future<void> _updateTask(PlannerTask task) async {
    await SecurePlannerStorageService.updateTask(task);
    await _loadTasks();
  }

  Future<void> _deleteTask(String id) async {
    await SecurePlannerStorageService.deleteTask(id);
    unawaited(TaskNotificationService.cancelTaskReminder(id));
    await _reloadTasksUiOnly();
  }

  void _toggleFilter(Importance importance) {
    setState(() {
      if (_activeFilters.contains(importance)) {
        _activeFilters.remove(importance);
      } else {
        _activeFilters.add(importance);
      }
    });
  }

  Future<void> _toggleCompleted(PlannerTask task) async {
    final updated = task.copyWith(
      completed: !task.completed,
      updatedAt: DateTime.now(),
    );

    await SecurePlannerStorageService.updateTask(updated);
    if (mounted) {
      setState(() {
        final i = _tasks.indexWhere((t) => t.id == updated.id);
        if (i != -1) _tasks[i] = updated;
      });
    }

    unawaited(() async {
      try {
        if (updated.completed) {
          await TaskNotificationService.cancelTaskReminder(updated.id);
          await SecureYearWrapStorage.recordTaskCompleted();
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
      } catch (e) {
        print('Failed to update reminder: $e');
      }
    }());
  }

  Future<void> _toggleGoalTask(TaskModel task) async {
    final goalId = task.goalId;
    if (goalId == null) return;

    final updated = task.copyWith(
      isCompleted: !task.isCompleted,
      updatedAt: DateTime.now(),
    );

    await SecureGoalsStorageService.updateGoalTask(goalId, updated);
    if (mounted) {
      setState(() {
        final i = _goalTasks.indexWhere((t) => t.id == updated.id);
        if (i != -1) _goalTasks[i] = updated;
      });
    }

    unawaited(() async {
      try {
        if (updated.isCompleted) {
          await TaskNotificationService.cancelTaskReminder(updated.id);
          await SecureYearWrapStorage.recordTaskCompleted();
        } else if (updated.reminderTime != null) {
          await TaskNotificationService.scheduleTaskReminder(
            taskId: updated.id,
            taskTitle: updated.title,
            reminderTime: updated.reminderTime!,
          );
        }
      } catch (e) {
        print('Failed to update reminder: $e');
      }
    }());
  }

  void _shiftWeek(int weeks) {
    setState(() {
      final newStart = _weekStart.add(Duration(days: weeks * 7));
      final minStart = _minAllowedWeekStart;
      _weekStart = newStart.isBefore(minStart) ? minStart : newStart;
    });
  }

  Future<void> openAddTaskSheet({DateTime? presetDate}) async {
    final targetDate = presetDate ?? _weekStart;
    final targetWeekStart = _mondayOf(targetDate);

    if (await isTaskLimitReachedForWeek(targetWeekStart)) {
      if (mounted) {
        showSubscriptionBottomSheet(context);
      }
      return; 
    }

    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return AddTaskSheet(
          presetDate: presetDate,
          onAdd: _saveTask,
          onAddGoalTask: _saveGoalLinkedTask,
        );
      },
    );
  }

  void _openEditTaskSheet(PlannerTask task) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return AddTaskSheet(
          existingTask: task,
          onAdd: _saveTask,
          onAddGoalTask: _saveGoalLinkedTask,
        );
      },
    );
  }

  Future<void> _saveGoalLinkedTask(
    TaskModel task,
    String goalId, {
    String? replacePlannerTaskId,
  }) async {
    if (replacePlannerTaskId != null) {
      await TaskNotificationService.cancelTaskReminder(replacePlannerTaskId);
      await SecurePlannerStorageService.deleteTask(replacePlannerTaskId);
    }

    final existing = await SecureGoalsStorageService.getGoalTasks(goalId);
    final alreadyThere = existing.any((t) => t.id == task.id);
    if (alreadyThere) {
      await SecureGoalsStorageService.updateGoalTask(goalId, task);
    } else {
      await SecureGoalsStorageService.saveGoalTask(goalId, task);
    }

    if (task.reminderTime != null && !task.isCompleted) {
      try {
        await TaskNotificationService.scheduleTaskReminder(
          taskId: task.id,
          taskTitle: task.title,
          reminderTime: task.reminderTime!,
        );
      } catch (e) {
        print('Failed to schedule reminder: $e');
      }
    } else {
      await TaskNotificationService.cancelTaskReminder(task.id);
    }

    await _loadTasks();
  }

  void _shareTask(PlannerTask task, BuildContext context) {
    final dateStr =
        '${task.date.day.toString().padLeft(2, '0')}.${task.date.month.toString().padLeft(2, '0')}.${task.date.year}';
    final timeStr = _formatTime(task.time);

    final text = '${S.of(context).zadach} ${task.title}\n${S.of(context).dat} $dateStr\n${S.of(context).vrem} $timeStr';

    unawaited(shareWaveText(text));
  }

  
  Future<void> _duplicatePlannerTask(
    PlannerTask task, {
    required bool toNextDay,
  }) async {
    final taskDay = DateTime(
      task.date.year,
      task.date.month,
      task.date.day,
    );
    final newDate = toNextDay
        ? taskDay.add(const Duration(days: 1))
        : task.date;

    final targetWeek = _mondayOf(newDate);

    if (await isTaskLimitReachedForWeek(targetWeek)) {
      if (mounted) {
        showSubscriptionBottomSheet(context);
      }
      return;
    }

    final duplicatedTask = task.copyWith(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: newDate,
      completed: false,
    );

    await SecurePlannerStorageService.saveTask(duplicatedTask);

    await TaskNotificationService.scheduleTaskReminder(
      taskId: duplicatedTask.id,
      taskTitle: duplicatedTask.title,
      reminderTime: DateTime(
        duplicatedTask.date.year,
        duplicatedTask.date.month,
        duplicatedTask.date.day,
        duplicatedTask.time.hour,
        duplicatedTask.time.minute,
      ),
    );

    await _loadTasks();
  }


  Future<void> _showTaskMenu({
    required BuildContext context,
    required Offset globalPosition,
    required PlannerTask task,
  }) async {

    final selected = await showWaveMenu(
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
      _openEditTaskSheet(task);
    } else if (selected == 'duplicate') {
      await _duplicatePlannerTask(task, toNextDay: false);
    } else if (selected == 'duptonextday') {
      await _duplicatePlannerTask(task, toNextDay: true);
    } else if (selected == 'share') {
      _shareTask(task, context);
    } else if (selected == 'delete') {
      await _deleteTask(task.id);
    }
  }

  void _openEditGoalTaskSheet(TaskModel task) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return _EditGoalTaskSheet(
          existingTask: task,
          onSave: (title, reminderTime, importance, goalId, emoji) async {
            final oldGoalId = task.goalId;
            if (oldGoalId == null) return;
            if (goalId == null) {
              final when = reminderTime ?? DateTime.now();
              await SecureGoalsStorageService.deleteGoalTask(
                oldGoalId,
                task.id,
              );
              await _saveTask(
                PlannerTask(
                  id: task.id,
                  title: title,
                  date: DateTime(when.year, when.month, when.day),
                  time: TimeOfDay.fromDateTime(when),
                  importance: importance,
                  completed: task.isCompleted,
                ),
              );
              return;
            }

            final targetGoalId = goalId;
            final updated = task.copyWith(
              title: title,
              reminderTime: reminderTime,
              importance: importance,
              emoji: emoji ?? task.emoji,
              goalId: targetGoalId,
            );

            if (reminderTime != null && !updated.isCompleted) {
              await TaskNotificationService.scheduleTaskReminder(
                taskId: updated.id,
                taskTitle: updated.title,
                reminderTime: reminderTime,
              );
            } else {
              await TaskNotificationService.cancelTaskReminder(updated.id);
            }

            await DataSyncService.moveGoalTask(
              fromGoalId: oldGoalId,
              toGoalId: targetGoalId,
              task: updated,
            );
            await _loadTasks();
          },
        );
      },
    );
  }

  Future<void> _deleteGoalTask(TaskModel task) async {
    if (task.goalId == null) return;
    await TaskNotificationService.cancelTaskReminder(task.id);
    await SecureGoalsStorageService.deleteGoalTask(task.goalId!, task.id);
    await _loadTasks();
  }

  void _shareGoalTask(TaskModel task, BuildContext context) {

    String dateTimeStr = '';
    if (task.reminderTime != null) {
      final d = task.reminderTime!;
      final dateStr =
          '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';
      final timeStr = _formatTime(TimeOfDay.fromDateTime(d));
      dateTimeStr = '\n${S.of(context).dat} $dateStr\n${S.of(context).vrem} $timeStr';
    }

    final text = '${S.of(context).zadach} ${task.title}$dateTimeStr';

    unawaited(shareWaveText(text));
  }

  
  Future<void> _duplicateGoalTask(
    TaskModel task, {
    required bool toNextDay,
  }) async {
    final newReminderTime = toNextDay && task.reminderTime != null
        ? task.reminderTime!.add(const Duration(days: 1))
        : task.reminderTime;

    final duplicatedTask = task.copyWith(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      reminderTime: newReminderTime,
      isCompleted: false,
    );

    await SecureGoalsStorageService.saveGoalTask(
      task.goalId!,
      duplicatedTask,
    );

    if (newReminderTime != null) {
      await TaskNotificationService.scheduleTaskReminder(
        taskId: duplicatedTask.id,
        taskTitle: duplicatedTask.title,
        reminderTime: newReminderTime,
      );
    }

    await _loadTasks();
  }

  


  Future<void> _showGoalTaskMenu({
    required BuildContext context,
    required Offset globalPosition,
    required TaskModel task,
  }) async {
    final selected = await showWaveMenu(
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
      _openEditGoalTaskSheet(task);
    } else if (selected == 'duplicate') {
      await _duplicateGoalTask(task, toNextDay: false);
    } else if (selected == 'duptonextday') {
      await _duplicateGoalTask(task, toNextDay: true);
    } else if (selected == 'share') {
      _shareGoalTask(task, context);
    } else if (selected == 'delete') {
      await _deleteGoalTask(task);
    }
  }

  DateTime _fullDateTime(dynamic item) {
    final taskItem = item['task'];
    if (item['type'] == 'planner') {
      final task = taskItem as PlannerTask;
      return DateTime(
        task.date.year,
        task.date.month,
        task.date.day,
        task.time.hour,
        task.time.minute,
      );
    }
    return (taskItem as TaskModel).reminderTime!;
  }

  Map<DateTime, List<dynamic>> _groupedTasksForWeek() {
    final weekEnd = _weekStart.add(const Duration(days: 6));

    List<dynamic> allTasks = [];

    for (var task in _tasks) {
      allTasks.add({'type': 'planner', 'task': task});
    }
    for (var task in _goalTasks) {
      if (task.reminderTime != null) {
        allTasks.add({'type': 'goal', 'task': task});
      }
    }

    final filtered = allTasks.where((item) {
      final taskItem = item['task'];
      final taskDate = item['type'] == 'planner'
          ? _dateOnly((taskItem as PlannerTask).date)
          : _dateOnly((taskItem as TaskModel).reminderTime!);


      final inWeek =
          !taskDate.isBefore(_weekStart) &&
          !taskDate.isAfter(weekEnd);

      if (!inWeek) return false;
      if (_activeFilters.isEmpty) return true;

      if (item['type'] == 'planner') {
        final task = taskItem as PlannerTask;

        return task.importance != null &&
            _activeFilters.contains(task.importance);
      }

      if (item['type'] == 'goal') {
        final task = taskItem as TaskModel;

        return task.importance != null &&
            _activeFilters.contains(task.importance);
      }

      return false;
    }).toList();

    final now = DateTime.now();
    final today = _dateOnly(now);
    final isEndOfDay = now.hour >= 22;

    filtered.sort((a, b) {
      if (isEndOfDay) {
        final dateA = _dateOnly(_fullDateTime(a));
        final dateB = _dateOnly(_fullDateTime(b));

        if (dateA == today && dateB == today) {
          final taskA = a['task'];
          final taskB = b['task'];

          final completedA = a['type'] == 'planner'
              ? (taskA as PlannerTask).completed
              : (taskA as TaskModel).isCompleted;

          final completedB = b['type'] == 'planner'
              ? (taskB as PlannerTask).completed
              : (taskB as TaskModel).isCompleted;

          if (completedA != completedB) {
            return completedA ? 1 : -1;
          }
        }
      }

      return _fullDateTime(a).compareTo(_fullDateTime(b));
    });

    final grouped = <DateTime, List<dynamic>>{};
    for (final item in filtered) {
      final taskItem = item['task'];
      final key = item['type'] == 'planner'
          ? _dateOnly((taskItem as PlannerTask).date)
          : _dateOnly((taskItem as TaskModel).reminderTime!);
      grouped.putIfAbsent(key, () => []);
      grouped[key]!.add(item);
    }

    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return Scaffold(
        extendBody: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final grouped = _groupedTasksForWeek();
    final sortedDates = grouped.keys.toList()..sort();
    final today = _dateOnly(DateTime.now());
    final canGoPrevious = _weekStart.isAfter(_minAllowedWeekStart);

    final isCurrentWeek = _weekStart.isAtSameMomentAs(_mondayOf(DateTime.now()));

    final overdueCount = _groupedOverdueTasks().values.fold<int>(
      0,
      (sum, tasks) => sum + tasks.length,
    );

    List<DateTime> upcomingDates = sortedDates;
    List<DateTime> pastDates = [];

    if (isCurrentWeek) {
      upcomingDates = sortedDates.where((d) => !d.isBefore(today)).toList();
      pastDates = sortedDates.where((d) => d.isBefore(today)).toList();
    }

    final hasPastSection = pastDates.isNotEmpty;
    final totalItems = upcomingDates.length + 
        (hasPastSection ? (1 + (_isPastCollapsed ? 0 : pastDates.length)) : 0);

    return Scaffold(
      extendBody: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: ImportanceFilterBar(
                activeFilters: _activeFilters,
                onToggle: _toggleFilter,
                overdueCount: overdueCount,
                onOpenOverdue: _openOverdueTasksSheet,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: WeekSwitcher(
                label: _weekRangeLabel(_weekStart, context),
                canGoPrevious: canGoPrevious,
                onPrevious: canGoPrevious ? () => _shiftWeek(-1) : null,
                onNext: () => _shiftWeek(1),
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: refresh,
                child: totalItems == 0
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.6,
                            child: Center(
                              child: Text(
                                S.of(context).noTasks,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 110, 110, 110),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 150),
                        itemCount: totalItems,
                        itemBuilder: (context, index) {
                          if (hasPastSection && index == upcomingDates.length) {
                            return GestureDetector(
                              onTap: () async {
                                setState(() {
                                  _isPastCollapsed = !_isPastCollapsed;
                                });
                                final prefs = await SharedPreferences.getInstance();
                                await prefs.setBool('is_past_collapsed', _isPastCollapsed);
                              },
                              behavior: HitTestBehavior.opaque,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 30, bottom: 10),
                                child: Row(
                                  children: [
                                    Text(
                                      S.of(context).prochl,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withOpacity(0.45),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Icon(
                                      _isPastCollapsed
                                          ? Icons.keyboard_arrow_down
                                          : Icons.keyboard_arrow_up,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withOpacity(0.45),
                                      size: 20,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Divider(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withOpacity(0.15),
                                        thickness: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }

                          final bool inPastSection =
                              hasPastSection && index > upcomingDates.length;
                          final date = inPastSection
                              ? pastDates[index - upcomingDates.length - 1]
                              : upcomingDates[index];
                          final dayTasks = grouped[date]!;
                          final isPastDay = date.isBefore(today);
                          final isLast = index == totalItems - 1;

                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: isLast ? 0 : 18,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _dayLabel(date, context),
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context).colorScheme.onSurface,
                                      ),
                                    ),
                                    if (!isPastDay)
                                      RoundIconButton(
                                        small: true,
                                        icon: Icons.add,
                                        onTap: () => openAddTaskSheet(presetDate: date),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                for (final taskItem in dayTasks)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: taskItem['type'] == 'planner'
                                        ? TaskTile(
                                            task: taskItem['task'] as PlannerTask,
                                            highlightAsUnfinished: _shouldHighlightPlannerTask(
                                              taskItem['task'] as PlannerTask,
                                            ),
                                            onToggle: () =>
                                                _toggleCompleted(taskItem['task']),
                                            onDelete: () =>
                                                _deleteTask((taskItem['task'] as PlannerTask).id),
                                            onLongPressStart: (details) => _showTaskMenu(
                                              context: context,
                                              globalPosition: details.globalPosition,
                                              task: taskItem['task'] as PlannerTask,
                                            ),
                                          )
                                        : GoalTaskTile(
                                            task: taskItem['task'] as TaskModel,
                                            highlightAsUnfinished: _shouldHighlightGoalTask(
                                              taskItem['task'] as TaskModel,
                                            ),
                                            onToggle: () async {
                                              final task = taskItem['task'] as TaskModel;

                                              final updated = task.copyWith(
                                                isCompleted: !task.isCompleted,
                                              );

                                              try {
                                                if (updated.isCompleted) {
                                                  await TaskNotificationService.cancelTaskReminder(updated.id);
                                                } else if (updated.reminderTime != null) {
                                                  await TaskNotificationService.scheduleTaskReminder(
                                                    taskId: updated.id,
                                                    taskTitle: updated.title,
                                                    reminderTime: updated.reminderTime!,
                                                  );
                                                }
                                              } catch (e) {
                                                print('Failed to update reminder: $e');
                                              }

                                              await SecureGoalsStorageService.updateGoalTask(
                                                task.goalId!,
                                                updated,
                                              );

                                              await _loadTasks();
                                            },
                                            onLongPressStart: (details) => _showGoalTaskMenu(
                                              context: context,
                                              globalPosition: details.globalPosition,
                                              task: taskItem['task'] as TaskModel,
                                            ),
                                          )
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  DateTime _mondayOf(DateTime date) {
    final d = _dateOnly(date);
    return d.subtract(Duration(days: d.weekday - 1));
  }
}

bool _isPlannerTaskExpired(PlannerTask task) {
  if (task.completed) return false;

  final taskDateTime = DateTime(
    task.date.year,
    task.date.month,
    task.date.day,
    task.time.hour,
    task.time.minute,
  );

  return taskDateTime.isBefore(DateTime.now());
}

String _formatTime(TimeOfDay time) {
  final hour = time.hour.toString().padLeft(2, '0');
  final minute = time.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

bool _isTaskExpired(TaskModel task) {
  if (task.reminderTime == null) return false;

  if (task.isCompleted) return false;

  return task.reminderTime!.isBefore(DateTime.now());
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

String _importanceLabel(BuildContext context, Importance importance) {
  switch (importance) {
    case Importance.high:
      return S.of(context).high;
    case Importance.medium:
      return S.of(context).medium;
    case Importance.low:
      return S.of(context).low;
  }
}

List<String> _getMonths(BuildContext context) {
  return [
    '',
    S.of(context).jan,
    S.of(context).feb,
    S.of(context).mar,
    S.of(context).apr,
    S.of(context).may,
    S.of(context).jun,
    S.of(context).jul,
    S.of(context).aug,
    S.of(context).sep,
    S.of(context).oct,
    S.of(context).nov,
    S.of(context).dec,
  ];
}

String _dayLabel(DateTime date, BuildContext context) {
  final today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  final tomorrow = today.add(const Duration(days: 1));
  final d = DateTime(date.year, date.month, date.day);

  if (d == today) return S.of(context).seg;
  if (d == tomorrow) return S.of(context).tomorrow;

  final months = _getMonths(context);
  final locale = Localizations.localeOf(context).languageCode;

  final dayStr = d.day.toString().padLeft(2, '0');

  if (locale == 'en') {
    return '${months[d.month]} $dayStr';
  }
  return '$dayStr ${months[d.month]}';
}

String _weekRangeLabel(DateTime weekStart, BuildContext context) {
  final locale = Localizations.localeOf(context).languageCode;
  final weekEnd = weekStart.add(const Duration(days: 6));
  final months = _getMonths(context);

  final startDayStr = weekStart.day.toString().padLeft(2, '0');
  final endDayStr = weekEnd.day.toString().padLeft(2, '0');

  if (locale == 'en') {
    if (weekStart.month == weekEnd.month) {
      return '${months[weekStart.month]} $startDayStr - $endDayStr';
    }
    return '${months[weekStart.month]} $startDayStr - ${months[weekEnd.month]} $endDayStr';
  }

  if (weekStart.month == weekEnd.month) {
    return '$startDayStr - $endDayStr ${months[weekEnd.month]}';
  }
  return '$startDayStr ${months[weekStart.month]} - $endDayStr ${months[weekEnd.month]}';
}

class RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool small;

  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(
          icon,
          size: small ? 20 : 24,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}

class ImportanceFilterBar extends StatelessWidget {
  final Set<Importance> activeFilters;
  final Function(Importance) onToggle;
  final int overdueCount;
  final VoidCallback onOpenOverdue;

  const ImportanceFilterBar({
    super.key,
    required this.activeFilters,
    required this.onToggle,
    required this.overdueCount,
    required this.onOpenOverdue,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final showUnfinished = overdueCount > 0;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 64),
      padding: EdgeInsets.symmetric(
        horizontal: 15,
        vertical: showUnfinished ? 10 : 0,
      ),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(34),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            S.of(context).importance,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: Importance.values.map((importance) {
              final active = activeFilters.contains(importance);

              return GestureDetector(
                onTap: () => onToggle(importance),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: _importanceColor(importance),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Text(
                      _importanceLabel(context, importance),
                      style: TextStyle(
                        fontSize: 16,
                        color: active
                            ? theme.colorScheme.onSurface
                            : theme.colorScheme.onSurface.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          if (showUnfinished) ...[
            const SizedBox(height: 12),
            InkWell(
              onTap: onOpenOverdue,
              borderRadius: BorderRadius.circular(12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      S.of(context).unfinishedTasks,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 24,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '$overdueCount',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            height: 1,
                            color: theme.colorScheme.onSurface.withOpacity(0.45),
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          size: 20,
                          color: theme.colorScheme.onSurface.withOpacity(0.35),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class WeekSwitcher extends StatelessWidget {
  final String label;
  final bool canGoPrevious;
  final VoidCallback? onPrevious;
  final VoidCallback onNext;

  const WeekSwitcher({
    super.key,
    required this.label,
    required this.canGoPrevious,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 25,
      child: Row(
        children: [
          _WeekArrowButton(
            icon: Icons.chevron_left,
            onTap: onPrevious,
            enabled: canGoPrevious,
          ),
          Expanded(
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ),
          _WeekArrowButton(
            icon: Icons.chevron_right,
            onTap: onNext,
            enabled: true,
          ),
        ],
      ),
    );
  }
}

class _WeekArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final bool enabled;

  const _WeekArrowButton({
    required this.icon,
    required this.onTap,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = enabled
        ? Theme.of(context).colorScheme.onSurface
        : Theme.of(context).colorScheme.onSurface.withOpacity(0.3);

    return InkWell(
      onTap: enabled ? onTap : null,
      child: SizedBox(
        width: 34,
        height: 34,
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }
}

class TaskTile extends StatelessWidget {
  final PlannerTask task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final void Function(LongPressStartDetails details)? onLongPressStart;
  final bool highlightAsUnfinished;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
    this.onLongPressStart,
    this.highlightAsUnfinished = false,
  });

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

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onLongPressStart: onLongPressStart,
      onSecondaryTapDown: onLongPressStart == null
          ? null
          : (d) => onLongPressStart!(
                LongPressStartDetails(
                  globalPosition: d.globalPosition,
                  localPosition: d.localPosition,
                ),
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
            color: highlightAsUnfinished
                ? Colors.red
                : Colors.white.withOpacity(isDark ? 0.18 : 0.6),
            width: highlightAsUnfinished ? 1.8 : 1,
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
                onToggle();
                if (!task.completed) {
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
                    color: task.completed ? const Color(0xFF008CFF) : isDark
                        ? Colors.grey
                        : Colors.white,
                    boxShadow: [
                      inset.BoxShadow(
                        color: task.completed
                            ? Colors.blue.shade700
                            : Colors.black.withOpacity(0.15),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                        inset: true,
                      ),
                    ],
                  ),
                  child: task.completed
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
                      color: task.completed ? Colors.grey : onSurface,
                      decoration:
                          task.completed ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  Text(
                    _formatTime(task.time),
                    style: TextStyle(
                      fontSize: 15,
                      color: _isPlannerTaskExpired(task)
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
}

class GoalTaskTile extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onToggle;
  final void Function(LongPressStartDetails details)? onLongPressStart;
  final bool highlightAsUnfinished;

  const GoalTaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    this.onLongPressStart,
    this.highlightAsUnfinished = false,
  });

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

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    
    return GestureDetector(
      onLongPressStart: onLongPressStart,
      onSecondaryTapDown: onLongPressStart == null
          ? null
          : (d) => onLongPressStart!(
                LongPressStartDetails(
                  globalPosition: d.globalPosition,
                  localPosition: d.localPosition,
                ),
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
            color: highlightAsUnfinished
                ? Colors.red
                : Colors.white.withOpacity(isDark ? 0.18 : 0.6),
            width: highlightAsUnfinished ? 1.8 : 1,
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
                onToggle();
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
                  if (task.reminderTime != null)
                    Text(
                      _formatTime(TimeOfDay.fromDateTime(task.reminderTime!)),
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
            if (task.emoji != null && task.emoji!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Text(
                  task.emoji!,
                  style: const TextStyle(fontSize: 18),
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
}



class AddTaskSheet extends StatefulWidget {
  final DateTime? presetDate;
  final PlannerTask? existingTask;
  final Future<void> Function(PlannerTask task) onAdd;
  final Future<void> Function(
    TaskModel task,
    String goalId, {
    String? replacePlannerTaskId,
  })? onAddGoalTask;

  const AddTaskSheet({
    super.key,
    this.presetDate,
    this.existingTask,
    required this.onAdd,
    this.onAddGoalTask, 
  });

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final TextEditingController _titleController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  Importance? _selectedImportance;
  List<GoalModel> _goals = [];
  String? _selectedGoalId;

  bool get _isEditing => widget.existingTask != null;

  @override
  void initState() {
    super.initState();
    if (widget.existingTask != null) {
      final task = widget.existingTask!;
      _titleController.text = task.title;
      _selectedDate = task.date;
      _selectedTime = task.time;
      _selectedImportance = task.importance;
    } else {
      _selectedDate = widget.presetDate;
    }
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
    _titleController.dispose();
    super.dispose();
  }

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  Future<void> _pickDateTime() async {
    if (widget.presetDate != null && !_isEditing) {
      final isToday = _dateOnlyEquals(widget.presetDate!, _today);
      final time = await showTimePicker(
        context: context,
        initialTime: _selectedTime ?? TimeOfDay.now(),
      );
      if (time != null) {
        if (isToday) {
          final now = TimeOfDay.now();
          final pickedMinutes = time.hour * 60 + time.minute;
          final nowMinutes = now.hour * 60 + now.minute;
          if (pickedMinutes < nowMinutes) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(S.of(context).selectTime)),
              );
            }
            return;
          }
        }
        setState(() {
          _selectedTime = time;
        });
      }
      return;
    }

    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate != null && _selectedDate!.isAfter(_today)
          ? _selectedDate!
          : _today,
      firstDate: _today,
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );

    if (time == null) return;

    setState(() {
      _selectedDate = date;
      _selectedTime = time;
    });
  }

  bool _dateOnlyEquals(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  String _dateTimeText() {
    if (widget.presetDate != null && !_isEditing) {
      return _selectedTime == null
          ? S.of(context).selectTime
          : _formatTime(_selectedTime!);
    }

    if (_selectedDate == null || _selectedTime == null) {
      return S.of(context).selectTime;
    }

    final d = _selectedDate!;
    final dayStr = d.day.toString().padLeft(2, '0');
    final monthStr = d.month.toString().padLeft(2, '0');
    return "$dayStr.$monthStr.${d.year} ${_formatTime(_selectedTime!)}";
  }

  Future<void> _submit() async {
    if (_titleController.text.trim().isEmpty) return;
    if (_selectedDate == null) return;
    if (_selectedTime == null) return;

    final title = _titleController.text.trim();
    final taskId = widget.existingTask?.id ??
        DateTime.now().millisecondsSinceEpoch.toString();

    if (_selectedGoalId != null && widget.onAddGoalTask != null) {
      final goal = _goals.firstWhere((g) => g.id == _selectedGoalId);
      final reminderTime = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime!.hour,
        _selectedTime!.minute,
      );
      final goalTask = TaskModel(
        id: taskId,
        title: title,
        reminderTime: reminderTime,
        importance: _selectedImportance,
        emoji: goal.emoji,
        goalId: goal.id,
        isCompleted: widget.existingTask?.completed ?? false,
      );

      await widget.onAddGoalTask!(
        goalTask,
        goal.id,
        replacePlannerTaskId: _isEditing ? widget.existingTask!.id : null,
      );
    } else {
      final task = PlannerTask(
        id: taskId,
        title: title,
        date: _selectedDate!,
        time: _selectedTime!,
        importance: _selectedImportance,
        completed: widget.existingTask?.completed ?? false,
      );
      await widget.onAdd(task);
    }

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
        : S.of(context).dob;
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
                initialDate: _selectedDate ?? widget.presetDate ?? _today,
                initialTime: _selectedTime ?? TimeOfDay.now(),
                onChanged: (value) {
                  setState(() {
                    _selectedDate = DateTime(
                      value.year,
                      value.month,
                      value.day,
                    );

                    _selectedTime = TimeOfDay.fromDateTime(value);
                  });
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
                  onPressed: _submit,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditGoalTaskSheet extends StatefulWidget {
  final TaskModel existingTask;
  final Future<void> Function(
    String title,
    DateTime? reminderTime,
    Importance? importance,
    String? goalId,
    String? emoji,
  ) onSave;

  const _EditGoalTaskSheet({
    required this.existingTask,
    required this.onSave,
  });

  @override
  State<_EditGoalTaskSheet> createState() => _EditGoalTaskSheetState();
}

class _EditGoalTaskSheetState extends State<_EditGoalTaskSheet> {
  late final TextEditingController _titleController;
  DateTime? _selectedReminderTime;
  Importance? _selectedImportance;
  List<GoalModel> _goals = [];
  String? _selectedGoalId;
  bool _isFormValid = true;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.existingTask.title);
    _selectedReminderTime = widget.existingTask.reminderTime;
    _selectedImportance = widget.existingTask.importance;
    _selectedGoalId = widget.existingTask.goalId;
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

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedReminderTime ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: _selectedReminderTime != null
          ? TimeOfDay.fromDateTime(_selectedReminderTime!)
          : TimeOfDay.now(),
    );
    if (time == null) return;

    setState(() {
      _selectedReminderTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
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

    await widget.onSave(
      _titleController.text.trim(),
      _selectedReminderTime,
      _selectedImportance,
      _selectedGoalId,
      emoji,
    );

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;
    final headerText = S.of(context).izmenzad;
    final buttonText = S.of(context).sox;

    String formatReminderTime(DateTime dt) {
      final dayStr = dt.day.toString().padLeft(2, '0');
      final monthStr = dt.month.toString().padLeft(2, '0');
      final hourStr = dt.hour.toString().padLeft(2, '0');
      final minuteStr = dt.minute.toString().padLeft(2, '0');
      return '$dayStr.$monthStr.${dt.year} $hourStr:$minuteStr';
    }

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
                allowPastDates: true,
                onChanged: (value) {
                  setState(() {
                    _selectedReminderTime = value;
                  });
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



// this code was written by WAVES