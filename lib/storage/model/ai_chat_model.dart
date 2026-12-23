class AiHistoryMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  AiHistoryMessage({
    required this.text,
    required this.isUser,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'text': text,
        'isUser': isUser,
        'timestamp': timestamp.toIso8601String(),
      };

  factory AiHistoryMessage.fromJson(Map<String, dynamic> json) => AiHistoryMessage(
        text: json['text'] ?? '',
        isUser: json['isUser'] ?? true,
        timestamp: json['timestamp'] != null
            ? DateTime.parse(json['timestamp'])
            : DateTime.now(),
      );
}

class AiHistorySession {
  final String id;
  final List<AiHistoryMessage> messages;
  final DateTime updatedAt;

  AiHistorySession({
    required this.id,
    required this.messages,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'messages': messages.map((m) => m.toJson()).toList(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory AiHistorySession.fromJson(Map<String, dynamic> json) {
    var rawMsgs = json['messages'] as List? ?? [];
    List<AiHistoryMessage> parsedMsgs =
        rawMsgs.map((m) => AiHistoryMessage.fromJson(m)).toList();

    return AiHistorySession(
      id: json['id'] ?? '',
      messages: parsedMsgs,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }
}

// this code was written by WAVES