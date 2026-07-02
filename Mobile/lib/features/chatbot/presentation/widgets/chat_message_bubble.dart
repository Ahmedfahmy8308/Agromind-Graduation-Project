/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'dart:async';
import 'package:agromind/core/widgets/simple_markdown_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/models/chat_ui_models.dart';
import '../../domain/chat_theme_config.dart';
import 'chat_typing_dots.dart';

class ChatMessageBubble extends StatelessWidget {
  final ChatMsg msg;
  final ChatThemeConfig config;

  const ChatMessageBubble({
    super.key,
    required this.msg,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    if (msg.isTyping) {
      return Align(
        alignment: Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: config.cardBgColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
              bottomRight: Radius.circular(16),
              bottomLeft: Radius.circular(4),
            ),
            border: Border.all(color: config.borderColor),
          ),
          child: ChatTypingDots(
            color: config.primaryColor,
          ),
        ),
      );
    }

    final isUser = msg.isUser;
    final textDirection = _isRtl(msg.content) ? TextDirection.rtl : TextDirection.ltr;
    final bubbleContent = msg.animateTyping
        ? _StreamingMarkdownText(
            content: msg.content,
            baseStyle: GoogleFonts.dmSans(
              color: Colors.white,
              fontSize: 14,
              height: 1.5,
            ),
            textDirection: textDirection,
          )
        : SimpleMarkdownText(
            msg.content.trim().isEmpty ? ' ' : msg.content,
            baseStyle: GoogleFonts.dmSans(
              color: Colors.white,
              fontSize: 14,
              height: 1.5,
            ),
            textDirection: textDirection,
          );

    final bubble = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isUser ? config.userBubbleColor : config.cardBgColor,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(16),
          topRight: const Radius.circular(16),
          bottomLeft: Radius.circular(isUser ? 16 : 4),
          bottomRight: Radius.circular(isUser ? 4 : 16),
        ),
        border: Border.all(
          color: isUser
              ? config.primaryColor.withValues(alpha: 0.3)
              : config.borderColor,
        ),
      ),
      child: bubbleContent,
    );

    final avatar = Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: config.gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Icon(
        isUser ? Icons.person_rounded : Icons.smart_toy_rounded,
        color: Colors.white,
        size: 18,
      ),
    );

    final children = <Widget>[
      Flexible(child: bubble),
      const SizedBox(width: 8),
      avatar,
    ];

    final rtlChildren = <Widget>[
      Flexible(child: bubble),
      const SizedBox(width: 8),
      avatar,
    ];

    final ltrAssistantChildren = <Widget>[
      avatar,
      const SizedBox(width: 8),
      Flexible(child: bubble),
    ];

    final rowChildren = isUser
        ? children
        : (textDirection == TextDirection.rtl
            ? rtlChildren
            : ltrAssistantChildren);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Directionality(
        textDirection: textDirection,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment:
              isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: rowChildren,
        ),
      ),
    );
  }
}

bool _isRtl(String text) {
  return RegExp(
    r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]'
  ).hasMatch(text);
}

class _StreamingMarkdownText extends StatefulWidget {
  final String content;
  final TextStyle baseStyle;
  final TextDirection? textDirection;

  const _StreamingMarkdownText({
    required this.content,
    required this.baseStyle,
    this.textDirection,
  });

  @override
  State<_StreamingMarkdownText> createState() => _StreamingMarkdownTextState();
}

class _StreamingMarkdownTextState extends State<_StreamingMarkdownText> {
  String _visibleText = '';
  int _charIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    final fullText = widget.content;
    if (fullText.isEmpty) {
      _visibleText = '';
      return;
    }

    final totalLength = fullText.length;
    int step = 2;
    int speedMs = 25;

    if (totalLength > 800) {
      step = 6;
      speedMs = 15;
    } else if (totalLength > 300) {
      step = 4;
      speedMs = 20;
    }

    _timer = Timer.periodic(Duration(milliseconds: speedMs), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _charIndex += step;
        if (_charIndex >= fullText.length) {
          _visibleText = fullText;
          timer.cancel();
        } else {
          _visibleText = '${fullText.substring(0, _charIndex)}▌';
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SimpleMarkdownText(
      _visibleText.trim().isEmpty ? ' ' : _visibleText,
      baseStyle: widget.baseStyle,
      textDirection: widget.textDirection,
    );
  }
}
