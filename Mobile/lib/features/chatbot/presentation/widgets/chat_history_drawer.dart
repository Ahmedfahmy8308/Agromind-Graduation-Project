/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/models/chat_ui_models.dart';
import '../../domain/chat_theme_config.dart';

class ChatHistoryDrawer extends StatelessWidget {
  final List<Conversation> filteredConversations;
  final Conversation? activeConversation;
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onCloseHistoryDrawer;
  final VoidCallback onNewChat;
  final ValueChanged<Conversation> onSelectConversation;
  final ValueChanged<Conversation> onDeleteConversation;
  final VoidCallback onHome;
  final VoidCallback onLogout;
  final VoidCallback? onBackToModels;
  final ChatThemeConfig config;

  const ChatHistoryDrawer({
    super.key,
    required this.filteredConversations,
    required this.activeConversation,
    required this.searchController,
    required this.onSearchChanged,
    required this.onCloseHistoryDrawer,
    required this.onNewChat,
    required this.onSelectConversation,
    required this.onDeleteConversation,
    required this.onHome,
    required this.onLogout,
    this.onBackToModels,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 272,
      decoration: BoxDecoration(
        color: config.drawerBgColor,
        border: Border(
          right: BorderSide(color: config.borderColor, width: 0.5),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 14, 0),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/menu agromind.png',
                    height: 38,
                    fit: BoxFit.contain,
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: onCloseHistoryDrawer,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: config.cardBgColor,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: config.borderColor),
                      ),
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GestureDetector(
                onTap: onNewChat,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: config.gradientColors,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.add_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'New Chat',
                        style: GoogleFonts.dmSans(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: config.cardBgColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: config.borderColor),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search_rounded,
                      color: config.navTextColor,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: searchController,
                        style: GoogleFonts.dmSans(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search conversations...',
                          hintStyle: GoogleFonts.dmSans(
                            color: config.navTextColor,
                            fontSize: 13,
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        onChanged: onSearchChanged,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(
                    Icons.history_rounded,
                    color: config.navTextColor,
                    size: 14,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'CHAT HISTORY',
                    style: GoogleFonts.dmSans(
                      color: config.navTextColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: filteredConversations.isEmpty
                  ? LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight - 24,
                            ),
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: config.primaryColor.withValues(
                                        alpha: 0.12,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Icon(
                                      Icons.archive_outlined,
                                      color: config.primaryColor,
                                      size: 26,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    'No conversations yet',
                                    style: GoogleFonts.dmSans(
                                      color: config.primaryColor,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Start a new conversation and\nbegin your AI advisory\njourney with us',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.dmSans(
                                      color: config.navTextColor,
                                      fontSize: 12,
                                      height: 1.6,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: filteredConversations.length,
                      itemBuilder: (context, index) {
                        final conv = filteredConversations[index];
                        final isSelected = activeConversation?.id == conv.id;
                        return GestureDetector(
                          onTap: () => onSelectConversation(conv),
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 2),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? config.primaryColor.withValues(
                                      alpha: 0.12,
                                    )
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              border: isSelected
                                  ? Border.all(
                                      color: config.primaryColor.withValues(
                                        alpha: 0.3,
                                      ),
                                    )
                                  : null,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.chat_bubble_outline_rounded,
                                  color: isSelected
                                      ? config.primaryColor
                                      : config.navTextColor,
                                  size: 14,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    conv.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.dmSans(
                                      color: isSelected
                                          ? Colors.white
                                          : config.navTextColor,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => onDeleteConversation(conv),
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Icon(
                                      Icons.delete_outline_rounded,
                                      color: Colors.redAccent.withValues(alpha: 0.7),
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 8),
            Divider(color: config.borderColor, height: 1),
            const SizedBox(height: 4),
            if (onBackToModels != null)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  onBackToModels!();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.grid_view_rounded,
                        size: 17,
                        color: config.navTextColor,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'AI Models',
                        style: GoogleFonts.dmSans(
                          color: config.navTextColor,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                FocusManager.instance.primaryFocus?.unfocus();
                onHome();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.home_outlined,
                      size: 17,
                      color: config.navTextColor,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Home',
                      style: GoogleFonts.dmSans(
                        color: config.navTextColor,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: onLogout,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: config.borderColor),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.logout_rounded,
                        size: 17,
                        color: Color(0xFFEF5350),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Logout',
                        style: GoogleFonts.dmSans(
                          color: const Color(0xFFEF5350),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }
}
