import 'package:uuid/uuid.dart';

class MessageModel {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final String messageType;
  final String? filePath;
  final String aiModel;
  
  MessageModel({
    String? id,
    required this.content,
    required this.isUser,
    DateTime? timestamp,
    this.messageType = 'text',
    this.filePath,
    this.aiModel = 'gemini',
  })  : id = id ?? const Uuid().v4(),
        timestamp = timestamp ?? DateTime.now();
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'content': content,
      'isUser': isUser,
      'timestamp': timestamp.toIso8601String(),
      'messageType': messageType,
      'filePath': filePath,
      'aiModel': aiModel,
    };
  }
  
  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'],
      content: json['content'],
      isUser: json['isUser'],
      timestamp: DateTime.parse(json['timestamp']),
      messageType: json['messageType'] ?? 'text',
      filePath: json['filePath'],
      aiModel: json['aiModel'] ?? 'gemini',
    );
  }
  
  MessageModel copyWith({
    String? id,
    String? content,
    bool? isUser,
    DateTime? timestamp,
    String? messageType,
    String? filePath,
    String? aiModel,
  }) {
    return MessageModel(
      id: id ?? this.id,
      content: content ?? this.content,
      isUser: isUser ?? this.isUser,
      timestamp: timestamp ?? this.timestamp,
      messageType: messageType ?? this.messageType,
      filePath: filePath ?? this.filePath,
      aiModel: aiModel ?? this.aiModel,
    );
  }
}
