import 'package:flutter/material.dart';

class WaveAgentProfile {
  final String name;
  final int colorValue;
  final DateTime updatedAt;

  WaveAgentProfile({
    this.name = 'Wave Agent',
    this.colorValue = 0xFF008CFF,
    DateTime? updatedAt,
  }) : updatedAt =
            updatedAt ?? DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

  Color get color => Color(colorValue);

  WaveAgentProfile copyWith({
    String? name,
    int? colorValue,
    DateTime? updatedAt,
  }) {
    return WaveAgentProfile(
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'colorValue': colorValue,
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory WaveAgentProfile.fromJson(Map<String, dynamic> json) {
    final rawName = json['name']?.toString().trim() ?? '';
    final rawUpdatedAt = json['updatedAt']?.toString() ?? '';

    return WaveAgentProfile(
      name: rawName.isEmpty ? 'Wave Agent' : rawName,
      colorValue: (json['colorValue'] as num?)?.toInt() ?? 0xFF008CFF,
      updatedAt: DateTime.tryParse(rawUpdatedAt) ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    );
  }
}

typedef WaveAgentModel = WaveAgentProfile;

// this code was written by WAVES