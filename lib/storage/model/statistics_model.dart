class StatisticsModel {
  final int streakDays;
  final DateTime? lastCompletedDay;

  StatisticsModel({
    required this.streakDays,
    this.lastCompletedDay,
  });

  Map<String, dynamic> toJson() => {
        'streakDays': streakDays,
        'lastCompletedDay': lastCompletedDay?.toIso8601String(),
      };

  factory StatisticsModel.fromJson(Map<String, dynamic> json) {
    return StatisticsModel(
      streakDays: json['streakDays'] ?? 0,
      lastCompletedDay: json['lastCompletedDay'] != null
          ? DateTime.parse(json['lastCompletedDay'])
          : null,
    );
  }
}

// this code was written by WAVES