/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../data/models/chat_ui_models.dart';
import '../../domain/chat_theme_config.dart';
import 'chat_message_bubble.dart';

class ChatMessagesList extends StatelessWidget {
  final ScrollController scrollController;
  final List<ChatMsg> messages;
  final ChatThemeConfig config;

  const ChatMessagesList({
    super.key,
    required this.scrollController,
    required this.messages,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      itemCount: messages.length,
      itemBuilder: (context, i) => ChatMessageBubble(
        msg: messages[i],
        config: config,
      ),
    );
  }
}
