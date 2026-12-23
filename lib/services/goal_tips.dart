import 'package:flutter/material.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/storage/model/goal_model.dart';
import 'package:wave/storage/model/money_goal_model.dart';
import 'package:wave/storage/model/money_history_goal_model.dart';

class GoalTip {
  final String title;
  final String body;
  final IconData icon;
  final Color accent;

  const GoalTip({
    required this.title,
    required this.body,
    required this.icon,
    required this.accent,
  });
}

class GoalTips {
  static DateTime? _parseDotDate(String dateStr) {
    try {
      final parts = dateStr.split('.');
      if (parts.length != 3) return null;
      return DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
    } catch (_) {
      return null;
    }
  }

  static List<GoalTip> forRegularGoal({
    required BuildContext context,
    required GoalModel goal,
    required int activeTasks,
    required int completedTasks,
  }) {
    final s = S.of(context);
    final tips = <GoalTip>[];
    final deadline = _parseDotDate(goal.date);
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final progressPct = (goal.progress * 100).round();

    if (goal.progress >= 1.0) {
      tips.add(GoalTip(
        title: s.tipGoalDone,
        body: s.tipGoalDoneBody,
        icon: Icons.emoji_events_outlined,
        accent: const Color(0xFFFF8A00),
      ));
      return tips;
    }

    if (goal.progress >= 0.8) {
      tips.add(GoalTip(
        title: s.tipAlmostThere,
        body: s.tipAlmostThereBody(100 - progressPct),
        icon: Icons.flag_outlined,
        accent: const Color(0xFF008CFF),
      ));
    }

    if (activeTasks == 0 && completedTasks == 0) {
      tips.add(GoalTip(
        title: s.tipBreakDown,
        body: s.tipBreakDownBody,
        icon: Icons.checklist_rtl_rounded,
        accent: const Color(0xFF00C2A8),
      ));
    } else if (activeTasks == 0 && completedTasks > 0) {
      tips.add(GoalTip(
        title: s.tipNeedNextStep,
        body: s.tipNeedNextStepBody(progressPct),
        icon: Icons.add_task_rounded,
        accent: const Color(0xFF008CFF),
      ));
    }

    if (deadline != null) {
      final daysLeft = deadline.difference(todayDate).inDays;
      if (daysLeft < 0) {
        tips.add(GoalTip(
          title: s.tipDeadlinePassed,
          body: s.tipDeadlinePassedBody,
          icon: Icons.event_busy_rounded,
          accent: const Color(0xFFEC5656),
        ));
      } else if (daysLeft <= 7 && goal.progress < 0.7) {
        tips.add(GoalTip(
          title: s.tipDeadlineSoon,
          body: s.tipDeadlineSoonBody(daysLeft, progressPct),
          icon: Icons.timer_outlined,
          accent: const Color(0xFFFF8A00),
        ));
      } else if (daysLeft > 0) {
        final expected = 1.0 - (daysLeft / (daysLeft + goal.progress * 30 + 1));
        if (goal.progress + 0.15 < expected.clamp(0.0, 1.0) && goal.progress < 0.5) {
          tips.add(GoalTip(
            title: s.tipBehindPace,
            body: s.tipBehindPaceBody(daysLeft),
            icon: Icons.trending_up_rounded,
            accent: const Color(0xFF8B5CF6),
          ));
        }
      }
    }

    if (tips.isEmpty) {
      tips.add(GoalTip(
        title: s.tipKeepRhythm,
        body: s.tipKeepRhythmBody(progressPct),
        icon: Icons.bolt_outlined,
        accent: const Color(0xFF008CFF),
      ));
    }

    return tips.take(2).toList();
  }

  static List<GoalTip> forMoneyGoal({
    required BuildContext context,
    required MoneyGoalModel goal,
    required List<MoneyHistoryEntry> history,
  }) {
    final s = S.of(context);
    final tips = <GoalTip>[];
    final deadline = _parseDotDate(goal.targetDate);
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final left = (goal.targetAmount - goal.currentAmount).clamp(0.0, double.infinity);
    final progressPct = (goal.progress * 100).round();
    final currency = goal.currency;

    if (goal.progress >= 1.0) {
      tips.add(GoalTip(
        title: s.tipTargetReached,
        body: s.tipTargetReachedBody,
        icon: Icons.savings_outlined,
        accent: const Color(0xFFFF8A00),
      ));
      return tips;
    }

    final recentAdds = history.where((e) => e.isAdding).toList();
    if (recentAdds.isNotEmpty) {
      final avg = recentAdds
              .map((e) => e.amount)
              .fold<double>(0, (a, b) => a + b) /
          recentAdds.length;
      if (avg > 0 && left > 0) {
        final depositsLeft = (left / avg).ceil();
        tips.add(GoalTip(
          title: s.tipAtYourPace,
          body: s.tipAtYourPaceBody(
            '$currency${avg.toStringAsFixed(0)}',
            depositsLeft,
          ),
          icon: Icons.insights_outlined,
          accent: const Color(0xFF008CFF),
        ));
      }
    } else if (goal.currentAmount <= 0) {
      tips.add(GoalTip(
        title: s.tipFirstDeposit,
        body: s.tipFirstDepositBody,
        icon: Icons.payments_outlined,
        accent: const Color(0xFF00C2A8),
      ));
    }

    if (deadline != null && left > 0) {
      final daysLeft = deadline.difference(todayDate).inDays;
      final leftStr = '$currency${left.toStringAsFixed(0)}';
      if (daysLeft < 0) {
        tips.add(GoalTip(
          title: s.tipDeadlinePassed,
          body: s.tipDeadlinePassedMoneyBody(leftStr),
          icon: Icons.event_busy_rounded,
          accent: const Color(0xFFEC5656),
        ));
      } else if (daysLeft == 0) {
        tips.add(GoalTip(
          title: s.tipDueToday,
          body: s.tipDueTodayBody(leftStr),
          icon: Icons.today_outlined,
          accent: const Color(0xFFFF8A00),
        ));
      } else {
        final perDay = left / daysLeft;
        tips.add(GoalTip(
          title: s.tipPlanToDate,
          body: s.tipPlanToDateBody(
            daysLeft,
            '$currency${perDay.toStringAsFixed(0)}',
            progressPct,
          ),
          icon: Icons.calendar_month_outlined,
          accent: const Color(0xFF8B5CF6),
        ));
      }
    }

    if (tips.isEmpty) {
      tips.add(GoalTip(
        title: s.tipSteadyDeposits,
        body: s.tipSteadyDepositsBody(progressPct),
        icon: Icons.bolt_outlined,
        accent: const Color(0xFF008CFF),
      ));
    }

    return tips.take(2).toList();
  }

  static GoalTip? forStatistics({
    required BuildContext context,
    required int productivityPercent,
    required int completedTasks,
    required int totalTasks,
    required int streakDays,
    required String peakPeriod,
    required String mostProductiveDay,
  }) {
    final s = S.of(context);

    if (totalTasks == 0) {
      return GoalTip(
        title: s.tipQuietSoFar,
        body: s.tipQuietSoFarBody,
        icon: Icons.bar_chart_rounded,
        accent: const Color(0xFF008CFF),
      );
    }

    if (productivityPercent >= 80) {
      return GoalTip(
        title: s.tipStrongPeriod,
        body: s.tipStrongPeriodBody(
          productivityPercent,
          peakPeriod,
          mostProductiveDay,
        ),
        icon: Icons.auto_awesome,
        accent: const Color(0xFFFF8A00),
      );
    }

    if (productivityPercent < 40) {
      return GoalTip(
        title: s.tipTooMuchOpen,
        body: s.tipTooMuchOpenBody(completedTasks, totalTasks),
        icon: Icons.filter_list_rounded,
        accent: const Color(0xFFEC5656),
      );
    }

    if (streakDays >= 3) {
      return GoalTip(
        title: s.tipStreakMode,
        body: s.tipStreakModeBody(streakDays),
        icon: Icons.local_fire_department_outlined,
        accent: const Color(0xFFFF8400),
      );
    }

    return GoalTip(
      title: s.tipPeriodTip,
      body: s.tipPeriodTipBody(productivityPercent, peakPeriod),
      icon: Icons.lightbulb_outline_rounded,
      accent: const Color(0xFF00C2A8),
    );
  }
}

// this code was written by WAVES
