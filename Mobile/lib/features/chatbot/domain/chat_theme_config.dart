/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

class ChatThemeConfig {
  final String moduleContext;
  final String title;
  final Color primaryColor;
  final Color bgColor;
  final Color cardBgColor;
  final Color drawerBgColor;
  final Color borderColor;
  final Color subtleColor;
  final Color navTextColor;
  final Color userBubbleColor;
  final Color botBubbleColor;
  final String bgImage;
  final String welcomeSubtitle;
  final String onlineModelsText;
  final IconData activeIcon;
  final List<Color> gradientColors;
  final bool persistentBgImage;

  const ChatThemeConfig({
    required this.moduleContext,
    required this.title,
    required this.primaryColor,
    required this.bgColor,
    required this.cardBgColor,
    required this.drawerBgColor,
    required this.borderColor,
    required this.subtleColor,
    required this.navTextColor,
    required this.userBubbleColor,
    required this.botBubbleColor,
    required this.bgImage,
    required this.welcomeSubtitle,
    required this.onlineModelsText,
    required this.activeIcon,
    required this.gradientColors,
    required this.persistentBgImage,
  });

  factory ChatThemeConfig.fromType(String type) {
    switch (type.toLowerCase()) {
      case 'agriculture':
        return const ChatThemeConfig(
          moduleContext: 'agriculture',
          title: 'Agriculture AI',
          primaryColor: Color(0xFF4CAF50),
          bgColor: Color(0xFF0f2417),
          cardBgColor: Color(0xFF0D2B1A),
          drawerBgColor: Color(0xFF061510),
          borderColor: Color(0xFF1E4C28),
          subtleColor: Color(0xFF4A6E4A),
          navTextColor: Color(0xFFAAC8AA),
          userBubbleColor: Color(0xFF1A3D22),
          botBubbleColor: Color(0xFF0D2B1A),
          bgImage: 'assets/images/Agriculture Chatbot background.png',
          welcomeSubtitle: 'Ask me about crops, soil, irrigation,\nyield prediction and more.',
          onlineModelsText: 'Online · 12 models active',
          activeIcon: Icons.grass_rounded,
          gradientColors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
          persistentBgImage: false,
        );
      case 'aquaculture':
        return const ChatThemeConfig(
          moduleContext: 'aquaculture',
          title: 'Aquaculture AI',
          primaryColor: Color(0xFF00B4D8),
          bgColor: Color(0xFF0A2735),
          cardBgColor: Color(0xFF0A2735),
          drawerBgColor: Color(0xFF040D14),
          borderColor: Color(0xFF1A3848),
          subtleColor: Color(0xFF2A5D6E),
          navTextColor: Color(0xFF7AAFC4),
          userBubbleColor: Color(0xFF0A2232),
          botBubbleColor: Color(0xFF0A2735),
          bgImage: 'assets/images/Aquaculture Chatbot background.png',
          welcomeSubtitle: 'Ask me about fish health, water quality, feeding management, and pond management. I\'m here to help your farm thrive.',
          onlineModelsText: 'Online · 12 models active',
          activeIcon: Icons.water_rounded,
          gradientColors: [Color(0xFF0077B6), Color(0xFF00B4D8)],
          persistentBgImage: false,
        );
      case 'weather':
        return const ChatThemeConfig(
          moduleContext: 'weather',
          title: 'Weather AI',
          primaryColor: Color(0xFFE07535),
          bgColor: Color(0xFFCBB097),
          cardBgColor: Color(0xFFB8570D),
          drawerBgColor: Color(0xFFA9500C),
          borderColor: Color(0xFFEA8D43),
          subtleColor: Color(0xFFA9500C),
          navTextColor: Color(0xFFE0A162),
          userBubbleColor: Color(0xFFC3A289),
          botBubbleColor: Color(0xFFB8570D),
          bgImage: 'assets/images/Weather Chatbot background.png',
          welcomeSubtitle: 'Ask me about weather forecasts, drought risks, flood probabilities, and rainfall patterns.',
          onlineModelsText: 'Online · 12 models active',
          activeIcon: Icons.wb_cloudy_rounded,
          gradientColors: [Color(0xFFE07535), Color(0xFFF39C12)],
          persistentBgImage: true,
        );
      case 'energy':
        return const ChatThemeConfig(
          moduleContext: 'energy',
          title: 'Energy AI',
          primaryColor: Color(0xFFa99185),
          bgColor: Color(0xFF977a6c),
          cardBgColor: Color(0xFF6F4A38),
          drawerBgColor: Color(0xFF784D39),
          borderColor: Color(0xFF9A735E),
          subtleColor: Color(0xFFD2BCA8),
          navTextColor: Color(0xFFE8DCCF),
          userBubbleColor: Color(0xFFCBB2A0),
          botBubbleColor: Color(0xFF563826),
          bgImage: 'assets/images/Energy Chatbot background.png',
          welcomeSubtitle: 'Ask me about solar yield, energy consumption patterns, and optimization recommendations.',
          onlineModelsText: 'Online · 12 models active',
          activeIcon: Icons.bolt_rounded,
          gradientColors: [Color(0xFF784D39), Color(0xFFa99185)],
          persistentBgImage: true,
        );
      default:
        throw ArgumentError('Invalid chat theme type: $type');
    }
  }
}
