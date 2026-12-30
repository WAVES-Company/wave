import 'package:uuid/uuid.dart';

class GoalModel {
  final String id;
  final String name;
  final String emoji;
  final String date;
  final double progress;
  final bool pinned;
  final DateTime updatedAt;

  GoalModel({
    String? id,
    required this.name,
    required this.emoji,
    required this.date,
    this.progress = 0.0,
    this.pinned = false,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'emoji': emoji,
      'date': date,
      'progress': progress,
      'pinned': pinned,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  Map<String, dynamic> toSupabaseJson(String userId, String username) {
    return {
      'id': id,
      'user_id': userId,
      'username': username,
      'name': name,
      'emoji': emoji,
      'date': date,
      'progress': progress,
      'pinned': pinned,
    };
  }

  factory GoalModel.fromJson(Map<String, dynamic> json) {
    return GoalModel(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? json['title'] ?? '').toString(),
      emoji: (json['emoji'] ?? '').toString(),
      date: (json['date'] ?? '').toString(),
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      pinned: json['pinned'] == true || json['pinned'] == 'true',
      updatedAt: DateTime.tryParse(json['updatedAt']?.toString() ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    );
  }

  GoalModel copyWith({
    String? id,
    String? name,
    String? emoji,
    String? date,
    double? progress,
    bool? pinned,
    DateTime? updatedAt,
  }) {
    return GoalModel(
      id: id ?? this.id,
      name: name ?? this.name,
      emoji: emoji ?? this.emoji,
      date: date ?? this.date,
      progress: progress ?? this.progress,
      pinned: pinned ?? this.pinned,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

// this code was written by WAVES
