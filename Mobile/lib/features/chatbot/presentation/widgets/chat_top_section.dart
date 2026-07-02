/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/chat_theme_config.dart';

class ChatTopSection extends StatelessWidget {
  final VoidCallback onOpenHistoryDrawer;
  final VoidCallback onOpenProfile;
  final ChatThemeConfig config;

  const ChatTopSection({
    super.key,
    required this.onOpenHistoryDrawer,
    required this.onOpenProfile,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: config.bgColor,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: onOpenHistoryDrawer,
              child: Icon(
                Icons.menu_rounded,
                color: config.primaryColor,
                size: 32,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/images/chat_agromind.png',
                  height: 28,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 3),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: config.primaryColor,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      config.onlineModelsText,
                      style: GoogleFonts.dmSans(
                        color: config.navTextColor,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Spacer(),
            GestureDetector(
              onTap: onOpenProfile,
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: config.primaryColor.withValues(alpha: 0.15),
                  border: Border.all(
                    color: config.primaryColor.withValues(alpha: 0.45),
                  ),
                ),
                child: Icon(
                  Icons.person_rounded,
                  color: config.primaryColor,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
