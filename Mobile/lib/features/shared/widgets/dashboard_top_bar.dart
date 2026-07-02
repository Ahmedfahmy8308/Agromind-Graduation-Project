/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

const _kCardBgDefault = Color(0xFF0D2B1A);
const _kPrimaryDefault = Color(0xFF4CAF50);

/// Shared top bar used across all dashboard screens.
/// Renders the hamburger menu button, the AgroMind logo image, and a
/// person-icon avatar. Theme colours can be overridden for different sections
/// (e.g. aquaculture uses teal instead of green).
class DashboardTopBar extends StatelessWidget {
  final VoidCallback? onMenuTap;

  /// Background colour of the hamburger button container.
  final Color? menuBgColor;

  /// Border colour of the hamburger button container.
  final Color? menuBorderColor;

  /// Accent colour used for the avatar circle tint.
  final Color? avatarAccentColor;

  const DashboardTopBar({
    super.key,
    this.onMenuTap,
    this.menuBgColor,
    this.menuBorderColor,
    this.avatarAccentColor,
  });

  @override
  Widget build(BuildContext context) {
    final menuBg = menuBgColor ?? _kCardBgDefault;
    final accent = avatarAccentColor ?? _kPrimaryDefault;
    final sharedBorderColor = menuBorderColor ?? accent.withValues(alpha: 0.45);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              FocusManager.instance.primaryFocus?.unfocus();
              onMenuTap?.call();
            },
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: menuBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: sharedBorderColor, width: 1),
              ),
              child: Icon(Icons.menu_rounded, color: accent, size: 18),
            ),
          ),
          const Spacer(),
          Image.asset(
            'assets/images/dashboard agromind.png',
            height: 35,
            fit: BoxFit.contain,
          ),
          const Spacer(),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              FocusManager.instance.primaryFocus?.unfocus();
              context.push('/profile');
            },
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: menuBg,
                border: Border.all(color: sharedBorderColor, width: 1),
              ),
              child: Icon(Icons.person_rounded, color: accent, size: 18),
            ),
          ),
          //   Container(
          //   width: 38,
          //   height: 38,
          //   decoration: BoxDecoration(
          //     shape: BoxShape.circle,
          //     color: accent.withValues(alpha: 0.15),
          //     border: Border.all(
          //       color: accent.withValues(alpha: 0.45),
          //       width: 1,
          //     ),
          //   ),
          //   child: Icon(Icons.person_rounded, color: accent, size: 22),
          // ),
        ],
      ),
    );
  }
}
