import 'package:flutter/foundation.dart';

class LocalDataBus {
  static final ValueNotifier<int> goals = ValueNotifier(0);
  static final ValueNotifier<int> goalTasks = ValueNotifier(0);
  static final ValueNotifier<int> planner = ValueNotifier(0);
  static final ValueNotifier<int> moneyGoals = ValueNotifier(0);

  static void notifyGoals() => goals.value++;
  static void notifyGoalTasks() => goalTasks.value++;
  static void notifyPlanner() => planner.value++;
  static void notifyMoneyGoals() => moneyGoals.value++;
}

// this code was written by WAVES