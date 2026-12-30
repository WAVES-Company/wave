import 'package:uuid/uuid.dart';
import 'package:wave/storage/model/money_history_goal_model.dart';

class MoneyGoalModel {
  final String id;
  final double targetAmount;
  final double currentAmount;
  final String currency;
  final String targetDate;
  final double progress;
  final bool pinned;
  final DateTime updatedAt;

  MoneyGoalModel({
    String? id,
    required this.targetAmount,
    required this.currentAmount,
    required this.currency,
    required this.targetDate,
    this.progress = 0.0,
    this.pinned = false,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'targetAmount': targetAmount,
      'currentAmount': currentAmount,
      'currency': currency,
      'targetDate': targetDate,
      'progress': progress,
      'pinned': pinned,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  Map<String, dynamic> toSupabaseJson(String userId, String username, List<MoneyHistoryEntry> historyList) {
    return {
      'id': id,
      'user_id': userId,
      'username': username,
      'target_amount': targetAmount,
      'current_amount': currentAmount,
      'currency': currency,
      'target_date': targetDate,
      'progress': progress,
      'pinned': pinned,
      'history': historyList.map((e) => e.toJson()).toList(),
    };
  }

  factory MoneyGoalModel.fromJson(Map<String, dynamic> json) {
    num readNum(Object? a, Object? b) {
      final v = a ?? b;
      if (v is num) return v;
      return num.tryParse('$v') ?? 0;
    }

    return MoneyGoalModel(
      id: (json['id'] ?? '').toString(),
      targetAmount: readNum(json['target_amount'], json['targetAmount']).toDouble(),
      currentAmount: readNum(json['current_amount'], json['currentAmount']).toDouble(),
      currency: (json['currency'] ?? '').toString(),
      targetDate: (json['target_date'] ?? json['targetDate'] ?? '').toString(),
      progress: (json['progress'] as num?)?.toDouble() ??
          double.tryParse('${json['progress']}') ??
          0.0,
      pinned: json['pinned'] == true || json['pinned'] == 'true',
      updatedAt: DateTime.tryParse(json['updatedAt']?.toString() ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    );
  }

  MoneyGoalModel copyWith({
    String? id,
    double? targetAmount,
    double? currentAmount,
    String? currency,
    String? targetDate,
    double? progress,
    bool? pinned,
    DateTime? updatedAt,
  }) {
    return MoneyGoalModel(
      id: id ?? this.id,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      currency: currency ?? this.currency,
      targetDate: targetDate ?? this.targetDate,
      progress: progress ?? this.progress,
      pinned: pinned ?? this.pinned,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

// this code was written by WAVES
