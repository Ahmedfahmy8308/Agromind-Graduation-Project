/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class ChatMsg {
  final String id;
  final String content;
  final bool isUser;
  final DateTime time;
  final bool isTyping;
  final bool animateTyping;

  const ChatMsg({
    required this.id,
    required this.content,
    required this.isUser,
    required this.time,
    this.isTyping = false,
    this.animateTyping = false,
  });
}

class Conversation {
  final String id;
  String title;
  final List<ChatMsg> messages;
  final DateTime createdAt;

  Conversation({
    required this.id,
    required this.title,
    required this.messages,
    required this.createdAt,
  });
}
