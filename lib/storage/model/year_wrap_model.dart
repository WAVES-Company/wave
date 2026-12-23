class YearWrapModel {
  final int year;
  final int tasksCompleted;
  final int goalsCompleted;
  final int moneyGoalsCompleted;
  final double moneySaved;
  final int activeDays;
  final int bestStreak;
  final Set<String> activeDayKeys;

  const YearWrapModel({
    required this.year,
    this.tasksCompleted = 0,
    this.goalsCompleted = 0,
    this.moneyGoalsCompleted = 0,
    this.moneySaved = 0,
    this.activeDays = 0,
    this.bestStreak = 0,
    this.activeDayKeys = const {},
  });

  Map<String, dynamic> toJson() => {
        'year': year,
        'tasksCompleted': tasksCompleted,
        'goalsCompleted': goalsCompleted,
        'moneyGoalsCompleted': moneyGoalsCompleted,
        'moneySaved': moneySaved,
        'activeDays': activeDays,
        'bestStreak': bestStreak,
        'activeDayKeys': activeDayKeys.toList(),
      };

  factory YearWrapModel.fromJson(Map<String, dynamic> json) {
    final keys = (json['activeDayKeys'] as List?)
            ?.map((e) => e.toString())
            .toSet() ??
        {};
    return YearWrapModel(
      year: json['year'] as int? ?? DateTime.now().year,
      tasksCompleted: json['tasksCompleted'] as int? ?? 0,
      goalsCompleted: json['goalsCompleted'] as int? ?? 0,
      moneyGoalsCompleted: json['moneyGoalsCompleted'] as int? ?? 0,
      moneySaved: (json['moneySaved'] as num?)?.toDouble() ?? 0,
      activeDays: json['activeDays'] as int? ?? keys.length,
      bestStreak: json['bestStreak'] as int? ?? 0,
      activeDayKeys: keys,
    );
  }

  YearWrapModel copyWith({
    int? year,
    int? tasksCompleted,
    int? goalsCompleted,
    int? moneyGoalsCompleted,
    double? moneySaved,
    int? activeDays,
    int? bestStreak,
    Set<String>? activeDayKeys,
  }) {
    return YearWrapModel(
      year: year ?? this.year,
      tasksCompleted: tasksCompleted ?? this.tasksCompleted,
      goalsCompleted: goalsCompleted ?? this.goalsCompleted,
      moneyGoalsCompleted: moneyGoalsCompleted ?? this.moneyGoalsCompleted,
      moneySaved: moneySaved ?? this.moneySaved,
      activeDays: activeDays ?? this.activeDays,
      bestStreak: bestStreak ?? this.bestStreak,
      activeDayKeys: activeDayKeys ?? this.activeDayKeys,
    );
  }
}

// this code was written by WAVES