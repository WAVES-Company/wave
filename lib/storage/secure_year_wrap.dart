import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:wave/storage/model/year_wrap_model.dart';
import 'package:wave/storage/secure_statistics.dart';

class SecureYearWrapStorage {
  static const _storage = FlutterSecureStorage();
  static const _key = 'wave_year_wrap_local_v1';

  static Future<void> Function()? onChanged;

  static String _dayKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static Future<YearWrapModel> getForYear([int? year]) async {
    final y = year ?? DateTime.now().year;
    final all = await getAll();
    return all[y] ?? YearWrapModel(year: y);
  }

  static Future<Map<int, YearWrapModel>> getAll() async {
    final raw = await _storage.read(key: _key);
    if (raw == null || raw.isEmpty) return {};
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return map.map(
        (k, v) => MapEntry(
          int.parse(k),
          YearWrapModel.fromJson(v as Map<String, dynamic>),
        ),
      );
    } catch (_) {
      return {};
    }
  }

  static Future<Map<String, dynamic>> toSyncJson() async {
    final all = await getAll();
    return {
      for (final e in all.entries) e.key.toString(): e.value.toJson(),
    };
  }

  static Future<void> _writeAll(Map<int, YearWrapModel> all) async {
    final encoded = {
      for (final e in all.entries) e.key.toString(): e.value.toJson(),
    };
    await _storage.write(key: _key, value: jsonEncode(encoded));
  }

  static Future<void> _notifyChanged() async {
    final hook = onChanged;
    if (hook != null) {
      try {
        await hook();
      } catch (_) {}
    }
  }

  static Future<void> mergeFromSync(dynamic raw) async {
    if (raw is! Map) return;

    final local = await getAll();
    final server = <int, YearWrapModel>{};

    raw.forEach((key, value) {
      if (value is! Map) return;
      final year = int.tryParse(key.toString());
      if (year == null) return;
      server[year] = YearWrapModel.fromJson(
        Map<String, dynamic>.from(value),
      );
    });

    final years = {...local.keys, ...server.keys};
    final merged = <int, YearWrapModel>{};

    for (final year in years) {
      final a = local[year];
      final b = server[year];
      if (a == null) {
        merged[year] = b!;
        continue;
      }
      if (b == null) {
        merged[year] = a;
        continue;
      }

      final keys = {...a.activeDayKeys, ...b.activeDayKeys};
      merged[year] = YearWrapModel(
        year: year,
        tasksCompleted: a.tasksCompleted > b.tasksCompleted
            ? a.tasksCompleted
            : b.tasksCompleted,
        goalsCompleted: a.goalsCompleted > b.goalsCompleted
            ? a.goalsCompleted
            : b.goalsCompleted,
        moneyGoalsCompleted: a.moneyGoalsCompleted > b.moneyGoalsCompleted
            ? a.moneyGoalsCompleted
            : b.moneyGoalsCompleted,
        moneySaved: a.moneySaved > b.moneySaved ? a.moneySaved : b.moneySaved,
        activeDayKeys: keys,
        activeDays: keys.length,
        bestStreak: a.bestStreak > b.bestStreak ? a.bestStreak : b.bestStreak,
      );
    }

    await _writeAll(merged);
  }

  static Future<YearWrapModel> _mutate(
    YearWrapModel Function(YearWrapModel current) update,
  ) async {
    final y = DateTime.now().year;
    final all = await getAll();
    final current = all[y] ?? YearWrapModel(year: y);
    final next = update(current);
    all[y] = next;
    await _writeAll(all);
    await _notifyChanged();
    return next;
  }

  static Future<void> _markActiveDay(
    YearWrapModel Function(YearWrapModel) base,
  ) async {
    final now = DateTime.now();
    final today = _dayKey(now);
    final stats = await SecureStatisticsStorageService.getStats();

    await _mutate((current) {
      final next = base(current);
      final keys = Set<String>.from(next.activeDayKeys)..add(today);
      final best = stats.streakDays > next.bestStreak
          ? stats.streakDays
          : next.bestStreak;
      return next.copyWith(
        activeDayKeys: keys,
        activeDays: keys.length,
        bestStreak: best,
      );
    });
  }

  static Future<void> recordTaskCompleted() async {
    await _markActiveDay(
      (c) => c.copyWith(tasksCompleted: c.tasksCompleted + 1),
    );
  }

  static Future<void> recordGoalCompleted() async {
    await _markActiveDay(
      (c) => c.copyWith(goalsCompleted: c.goalsCompleted + 1),
    );
  }

  static Future<void> recordMoneyGoalCompleted() async {
    await _markActiveDay(
      (c) => c.copyWith(moneyGoalsCompleted: c.moneyGoalsCompleted + 1),
    );
  }

  static Future<void> recordMoneySaved(double amount) async {
    if (amount <= 0) return;
    await _markActiveDay(
      (c) => c.copyWith(moneySaved: c.moneySaved + amount),
    );
  }

  static Future<void> clear() async {
    await _storage.delete(key: _key);
  }
}

// this code was written by WAVES