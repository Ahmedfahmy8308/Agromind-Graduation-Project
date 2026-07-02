/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

void showModuleOptions({
  required BuildContext context,
  required String title,
  required String modelsPath,
  required Color accentColor,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.76),
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          color: const Color(0xFF061510),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          border: Border.all(
            color: accentColor.withValues(alpha: 0.35),
            width: 1,
          ),
        ),
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 48,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '$title Workspace',
              style: GoogleFonts.dmSans(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Select whether you want to chat with the AI assistant or run prediction models.',
              style: GoogleFonts.dmSans(
                color: const Color(0xFF8AAA8A),
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _OptionButton(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: 'AI Chat',
                    sub: 'Talk to advisor',
                    accentColor: accentColor,
                    onTap: () {
                      Navigator.pop(context);
                      context.push('$modelsPath?chat=1');
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _OptionButton(
                    icon: Icons.grid_view_rounded,
                    label: 'AI Models',
                    sub: 'Run predictions',
                    accentColor: accentColor,
                    onTap: () {
                      Navigator.pop(context);
                      context.push(modelsPath);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

class _OptionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sub;
  final Color accentColor;
  final VoidCallback onTap;

  const _OptionButton({
    required this.icon,
    required this.label,
    required this.sub,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF0D2B1A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: accentColor.withValues(alpha: 0.25)),
          boxShadow: [
            BoxShadow(
              color: accentColor.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: accentColor, size: 28),
            const SizedBox(height: 12),
            Text(
              label,
              style: GoogleFonts.dmSans(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              sub,
              style: GoogleFonts.dmSans(
                color: const Color(0xFF8AAA8A),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
