import 'dart:ui' show lerpDouble;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/pages/homepage.dart';
import 'package:wave/pages/homepage/goals/regulargoal/regulargoalPage.dart';
import 'package:wave/services/data_sync_service.dart';
import 'package:wave/storage/model/statistics_model.dart';
import 'package:wave/storage/secure.dart';
import 'package:wave/storage/secure_planner.dart';
import 'package:wave/storage/secure_goals.dart';
import 'package:wave/storage/secure_statistics.dart';
import 'package:wave/widgets/water_island.dart';

enum _StatsCardId {
  streak,
  productivity,
  bestDay,
  peak,
  closedTasks,
  chart,
}

class StatisticsPage extends StatefulWidget {
  final TimePeriod selectedPeriod;

  const StatisticsPage({super.key, this.selectedPeriod = TimePeriod.week});

  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {
  static const _orderPrefsKey = 'stats_card_order_v1';

  bool _isLoading = true;

  int _streakDays = 0;
  DateTime? _lastCompletedDay;

  int _productivityPercent = 0;
  String _mostProductiveDay = '-';
  String _peakActivityPeriod = '-';
  int _completedTasksWeek = 0;
  int _totalTasksWeek = 0;

  List<double> _chartActivity = [];
  List<int> _chartTaskCounts = [];
  List<String> _chartLabels = [];

  List<_StatsCardId> _cardOrder = List.of(_StatsCardId.values);

  @override
  void didUpdateWidget(covariant StatisticsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedPeriod != widget.selectedPeriod) {
      _loadAllStatistics();
    }
  }

  @override
  void initState() {
    super.initState();
    _loadAllStatistics();
  }

  Future<void> _loadCardOrder() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_orderPrefsKey);
    if (raw == null || raw.isEmpty) return;

    final parsed = <_StatsCardId>[];
    for (final name in raw) {
      final match = _StatsCardId.values.where((e) => e.name == name);
      if (match.isNotEmpty) parsed.add(match.first);
    }
    for (final id in _StatsCardId.values) {
      if (!parsed.contains(id)) parsed.add(id);
    }
    _cardOrder = parsed;
  }

  Future<void> _saveCardOrder() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _orderPrefsKey,
      _cardOrder.map((e) => e.name).toList(),
    );
  }

  Future<void> _loadAllStatistics() async {
    setState(() => _isLoading = true);

    await _loadCardOrder();

    final stats = await SecureStatisticsStorageService.getStats();
    _streakDays = stats.streakDays;
    _lastCompletedDay = stats.lastCompletedDay;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    DateTime periodStart;
    DateTime periodEnd;

    switch (widget.selectedPeriod) {
      case TimePeriod.week:
        periodStart = today.subtract(Duration(days: today.weekday - 1));
        periodEnd = periodStart.add(
          const Duration(days: 6, hours: 23, minutes: 59, seconds: 59),
        );
        break;
      case TimePeriod.month:
        periodStart = DateTime(now.year, now.month, 1);
        periodEnd = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
        break;
      case TimePeriod.year:
        periodStart = DateTime(now.year, 1, 1);
        periodEnd = DateTime(now.year, 12, 31, 23, 59, 59);
        break;
    }

    int labelCount = 7;
    if (widget.selectedPeriod == TimePeriod.week) {
      labelCount = 7;
    } else if (widget.selectedPeriod == TimePeriod.month) {
      labelCount = DateTime(now.year, now.month + 1, 0).day;
    } else if (widget.selectedPeriod == TimePeriod.year) {
      labelCount = 12;
    }

    List<int> periodCounts = List.filled(labelCount, 0);

    bool alreadyFinishedToday = false;
    if (_lastCompletedDay != null) {
      final lastDay = DateTime(
        _lastCompletedDay!.year,
        _lastCompletedDay!.month,
        _lastCompletedDay!.day,
      );
      if (lastDay.isAtSameMomentAs(today)) {
        alreadyFinishedToday = true;
      }
    }

    final plannerTasks = await SecurePlannerStorageService.getTasks();
    final goals = await SecureGoalsStorageService.getGoals();

    List<TaskModel> goalTasks = [];
    for (var goal in goals) {
      final tasks = await SecureGoalsStorageService.getGoalTasks(goal.id);
      goalTasks.addAll(tasks);
    }

    int completedCount = 0;
    int totalCount = 0;
    bool hasCompletedTaskToday = false;

    Map<DateTime, int> periodActivityCount = {};
    Map<String, int> periodOfDayCount = {
      S.of(context).morn: 0,
      S.of(context).day: 0,
      S.of(context).evn: 0,
      S.of(context).night: 0,
    };

    for (var task in plannerTasks) {
      final taskDate = DateTime(task.date.year, task.date.month, task.date.day);

      if (!taskDate.isBefore(periodStart) && !taskDate.isAfter(periodEnd)) {
        totalCount++;
        if (task.completed) {
          completedCount++;

          int index = 0;
          if (widget.selectedPeriod == TimePeriod.week) {
            index = taskDate.weekday - 1;
          } else if (widget.selectedPeriod == TimePeriod.month) {
            index = taskDate.day - 1;
          } else if (widget.selectedPeriod == TimePeriod.year) {
            index = taskDate.month - 1;
          }

          if (index >= 0 && index < labelCount) {
            periodCounts[index]++;
          }

          periodActivityCount[taskDate] =
              (periodActivityCount[taskDate] ?? 0) + 1;
          final period = _getPeriodOfDay(task.time.hour);
          periodOfDayCount[period] = (periodOfDayCount[period] ?? 0) + 1;
        }
      }

      if (taskDate.isAtSameMomentAs(today) && task.completed) {
        hasCompletedTaskToday = true;
      }
    }

    for (var task in goalTasks) {
      if (task.reminderTime != null) {
        final taskDate = DateTime(
          task.reminderTime!.year,
          task.reminderTime!.month,
          task.reminderTime!.day,
        );

        if (!taskDate.isBefore(periodStart) && !taskDate.isAfter(periodEnd)) {
          totalCount++;
          if (task.isCompleted) {
            completedCount++;

            int index = 0;
            if (widget.selectedPeriod == TimePeriod.week) {
              index = taskDate.weekday - 1;
            } else if (widget.selectedPeriod == TimePeriod.month) {
              index = taskDate.day - 1;
            } else if (widget.selectedPeriod == TimePeriod.year) {
              index = taskDate.month - 1;
            }

            if (index >= 0 && index < labelCount) {
              periodCounts[index]++;
            }

            periodActivityCount[taskDate] =
                (periodActivityCount[taskDate] ?? 0) + 1;
            final period = _getPeriodOfDay(task.reminderTime!.hour);
            periodOfDayCount[period] = (periodOfDayCount[period] ?? 0) + 1;
          }
        }

        if (taskDate.isAtSameMomentAs(today) && task.isCompleted) {
          hasCompletedTaskToday = true;
        }
      }
    }

    if (hasCompletedTaskToday &&
        !alreadyFinishedToday &&
        await SecureStorageService.isSubscribed()) {
      final oldStreak = _streakDays;
      _streakDays += 1;
      _lastCompletedDay = now;

      await SecureStatisticsStorageService.saveStats(
        StatisticsModel(
          streakDays: _streakDays,
          lastCompletedDay: _lastCompletedDay,
        ),
      );
      DataSyncService.uploadStatistics();

      if (mounted) {
        await DynamicIslandStreak.show(
          context,
          oldStreak: oldStreak,
          newStreak: _streakDays,
        );
      }
    }

    _totalTasksWeek = totalCount;
    _completedTasksWeek = completedCount;
    _productivityPercent =
        totalCount > 0 ? ((completedCount / totalCount) * 100).round() : 0;

    _chartTaskCounts = periodCounts;
    int maxTasks = periodCounts.fold(0, (max, e) => e > max ? e : max);

    if (maxTasks > 0) {
      _chartActivity = periodCounts.map((c) => c / maxTasks).toList();
    } else {
      _chartActivity = List.filled(labelCount, 0.0);
    }

    if (widget.selectedPeriod == TimePeriod.week) {
      _chartLabels = [
        S.of(context).pn2,
        S.of(context).vt2,
        S.of(context).sr2,
        S.of(context).cht2,
        S.of(context).pt2,
        S.of(context).sb2,
        S.of(context).vs2,
      ];
    } else if (widget.selectedPeriod == TimePeriod.month) {
      _chartLabels = List.generate(labelCount, (i) => '${i + 1}');
    } else if (widget.selectedPeriod == TimePeriod.year) {
      _chartLabels = [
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

    int maxCount = 0;
    DateTime? bestDate;

    periodActivityCount.forEach((date, count) {
      if (count > maxCount) {
        maxCount = count;
        bestDate = date;
      }
    });

    if (maxCount > 0 && bestDate != null) {
      switch (widget.selectedPeriod) {
        case TimePeriod.week:
          _mostProductiveDay = _getDayName(bestDate!.weekday);
          break;
        case TimePeriod.month:
          final dayStr = bestDate!.day.toString().padLeft(2, '0');
          final monthStr = bestDate!.month.toString().padLeft(2, '0');
          _mostProductiveDay = '$dayStr.$monthStr';
          break;
        case TimePeriod.year:
          _mostProductiveDay = _getMonthName(bestDate!.month);
          break;
      }
    } else {
      _mostProductiveDay = '-';
    }

    int maxPeriodCount = 0;
    String bestPeriod = '-';
    periodOfDayCount.forEach((period, count) {
      if (count > maxPeriodCount) {
        maxPeriodCount = count;
        bestPeriod = period;
      }
    });
    _peakActivityPeriod = maxPeriodCount > 0 ? bestPeriod : '-';


    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  String _getPeriodOfDay(int hour) {
    if (hour >= 6 && hour < 12) return S.of(context).morn;
    if (hour >= 12 && hour < 18) return S.of(context).day;
    if (hour >= 18 && hour < 23) return S.of(context).evn;
    return S.of(context).night;
  }

  String _getDayName(int dayOfWeek) {
    switch (dayOfWeek) {
      case 1:
        return S.of(context).pn;
      case 2:
        return S.of(context).vt;
      case 3:
        return S.of(context).sr;
      case 4:
        return S.of(context).cht;
      case 5:
        return S.of(context).pt;
      case 6:
        return S.of(context).sb;
      case 7:
        return S.of(context).vs;
      default:
        return '-';
    }
  }

  String _getMonthName(int month) {
    switch (month) {
      case 1:
        return S.of(context).jan1;
      case 2:
        return S.of(context).feb1;
      case 3:
        return S.of(context).mar1;
      case 4:
        return S.of(context).apr1;
      case 5:
        return S.of(context).may1;
      case 6:
        return S.of(context).jun1;
      case 7:
        return S.of(context).jul1;
      case 8:
        return S.of(context).aug1;
      case 9:
        return S.of(context).sep1;
      case 10:
        return S.of(context).oct1;
      case 11:
        return S.of(context).nov1;
      case 12:
        return S.of(context).dec1;
      default:
        return '-';
    }
  }

  Widget _statCard({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(20),
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 100),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: padding,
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
      child: child,
    );
  }

  Widget _buildCard(_StatsCardId id) {
    switch (id) {
      case _StatsCardId.streak:
        return _statCard(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  S.of(context).days,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 36,
                    height: 1.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                '$_streakDays',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 85,
                  height: 1.0,
                  fontWeight: FontWeight.w800,
                  color: Color.fromARGB(255, 255, 132, 0),
                ),
              ),
            ],
          ),
        );
      case _StatsCardId.productivity:
        return _statCard(
          padding:
              const EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).produc,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 36,
                  height: 1,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '$_productivityPercent%',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 40,
                    height: 1,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF008CFF),
                  ),
                ),
              ),
            ],
          ),
        );
      case _StatsCardId.bestDay:
        return _statCard(
          child: Stack(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.selectedPeriod == TimePeriod.year
                      ? S.of(context).producmonth
                      : S.of(context).producday,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    height: 1.0,
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Text(
                  _mostProductiveDay,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 36,
                    height: 1,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 236, 86, 86),
                  ),
                ),
              ),
            ],
          ),
        );
      case _StatsCardId.peak:
        return _statCard(
          child: Stack(
            children: [
              Positioned(
                right: 0,
                top: 0,
                child: Text(
                  _peakActivityPeriod,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 40,
                    height: 0.8,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 0, 189, 0),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  S.of(context).pkact,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    height: 1.0,
                  ),
                ),
              ),
            ],
          ),
        );
      case _StatsCardId.closedTasks:
        return _statCard(
          child: Stack(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  S.of(context).zakzad,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    height: 1.0,
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '$_completedTasksWeek',
                        style: const TextStyle(
                          overflow: TextOverflow.ellipsis,
                          height: 0.8,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 255, 179, 0),
                        ),
                      ),
                      TextSpan(
                        text: '/$_totalTasksWeek',
                        style: const TextStyle(
                          overflow: TextOverflow.ellipsis,
                          fontSize: 48,
                          height: 0.8,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 255, 179, 0),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      case _StatsCardId.chart:
        return _statCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: Text(
                  S.of(context).obzorak,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    height: 1.0,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 130,
                child: widget.selectedPeriod == TimePeriod.week
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(
                          _chartLabels.length,
                          (i) => _buildBar(
                            _chartLabels[i],
                            _chartActivity[i],
                            _chartTaskCounts[i],
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: List.generate(
                            _chartLabels.length,
                            (i) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4.0),
                              child: SizedBox(
                                width: 28,
                                child: _buildBar(
                                  _chartLabels[i],
                                  _chartActivity[i],
                                  _chartTaskCounts[i],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _loadAllStatistics,
        child: ReorderableListView.builder(
          padding: const EdgeInsets.only(bottom: 24, top: 4),
          buildDefaultDragHandles: false,
          proxyDecorator: (child, index, animation) {
            return AnimatedBuilder(
              animation: animation,
              builder: (context, _) {
                final t = Curves.easeOutCubic.transform(animation.value);
                return Material(
                  type: MaterialType.transparency,
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  color: Colors.transparent,
                  child: Transform.scale(
                    scale: lerpDouble(1.0, 1.01, t)!,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(34),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: (isDark ? 0.30 : 0.10) * t,
                            ),
                            blurRadius: lerpDouble(0, 18, t)!,
                            offset: Offset(0, lerpDouble(0, 8, t)!),
                          ),
                        ],
                      ),
                      child: child,
                    ),
                  ),
                );
              },
            );
          },
          itemCount: _cardOrder.length,
          onReorder: (oldIndex, newIndex) {
            setState(() {
              if (newIndex > oldIndex) newIndex -= 1;
              final item = _cardOrder.removeAt(oldIndex);
              _cardOrder.insert(newIndex, item);
            });
            _saveCardOrder();
          },
          itemBuilder: (context, index) {
            final id = _cardOrder[index];
            return ReorderableDelayedDragStartListener(
              key: ValueKey(id.name),
              index: index,
              child: _buildCard(id),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBar(String day, double fillPercent, int taskCount) {
    final double barHeight = (80 * fillPercent).clamp(6.0, 80.0);

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (taskCount > 0)
          Text(
            '$taskCount',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF008CFF),
            ),
          )
        else
          const SizedBox(height: 14),
        const SizedBox(height: 4),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: barHeight,
          width: 12,
          decoration: BoxDecoration(
            color: fillPercent > 0
                ? const Color(0xFF008CFF)
                : Colors.grey.withOpacity(0.3),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          day,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// this code was written by WAVES