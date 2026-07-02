/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class SendMessageRequest {
  final String conversationId;
  final String userMessage;
  final String? moduleContext;
  final String messageType;
  final bool includeRag;

  SendMessageRequest({
    required this.conversationId,
    required this.userMessage,
    this.moduleContext,
    this.messageType = 'text',
    this.includeRag = true,
  });

  Map<String, dynamic> toJson() => {
        'conversationId': conversationId,
        'userMessage': userMessage,
        if (moduleContext != null) 'moduleContext': moduleContext,
        'messageType': messageType,
        'includeRag': includeRag,
      };
}

class ChatResponse {
  final String conversationId;
  final String userMessage;
  final String messageType;
  final String botResponse;
  final String? botPayloadJson;
  final List<String>? sources;
  final double? confidence;
  final List<String>? attachmentUrls;
  final DateTime timestamp;

  ChatResponse({
    required this.conversationId,
    required this.userMessage,
    required this.messageType,
    required this.botResponse,
    this.botPayloadJson,
    this.sources,
    this.confidence,
    this.attachmentUrls,
    required this.timestamp,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    return ChatResponse(
      conversationId: json['conversationId'] ?? '',
      userMessage: json['userMessage'] ?? '',
      messageType: json['messageType'] ?? '',
      botResponse: json['botResponse'] ?? '',
      botPayloadJson: json['botPayloadJson'],
      sources: json['sources'] != null
          ? List<String>.from(json['sources'])
          : null,
      confidence: json['confidence']?.toDouble(),
      attachmentUrls: json['attachmentUrls'] != null
          ? List<String>.from(json['attachmentUrls'])
          : null,
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}

class ConversationHistoryResponse {
  final String conversationId;
  final String moduleContext;
  final String title;
  final List<MessageDto> messages;

  ConversationHistoryResponse({
    required this.conversationId,
    required this.moduleContext,
    required this.title,
    required this.messages,
  });

  factory ConversationHistoryResponse.fromJson(Map<String, dynamic> json) {
    final msgs = (json['messages'] as List<dynamic>? ?? [])
        .map((e) => MessageDto.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    return ConversationHistoryResponse(
      conversationId: (json['conversationId'] ?? json['conversation_id'] ?? '').toString(),
      moduleContext: json['moduleContext']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      messages: msgs,
    );
  }
}

class MessageDto {
  final int id;
  final String messageType;
  final String userMessage;
  final String botResponse;
  final DateTime timestamp;

  MessageDto({
    required this.id,
    required this.messageType,
    required this.userMessage,
    required this.botResponse,
    required this.timestamp,
  });

  factory MessageDto.fromJson(Map<String, dynamic> json) {
    return MessageDto(
      id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id']}') ?? 0,
      messageType: json['messageType']?.toString() ?? 'text',
      userMessage: json['userMessage']?.toString() ?? '',
      botResponse: json['botResponse']?.toString() ?? '',
      timestamp: DateTime.parse(json['timestamp'].toString()),
    );
  }
}

class ConversationResponse {
  final String id;
  final String moduleContext;
  final String title;
  final int messageCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  ConversationResponse({
    required this.id,
    required this.moduleContext,
    required this.title,
    required this.messageCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ConversationResponse.fromJson(Map<String, dynamic> json) {
    return ConversationResponse(
      id: json['id'] ?? '',
      moduleContext: json['moduleContext'] ?? '',
      title: json['title'] ?? '',
      messageCount: json['messageCount'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}
