/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

// ────────────────────────────────────────────────────────────────
// Sections available in the agriculture navigation
// ────────────────────────────────────────────────────────────────
enum AgricultureSection {
  chatAI,
  cropYieldPrediction,
  diseaseDetection,
  cropRecommendation,
  fertilizerOptimizer,
  irrigationTypeRecommendation,
  fruitTypePrediction,
  fruitRipenessDetection,
}

// ────────────────────────────────────────────────────────────────
// Design constants (matches dashboard drawer)
// ────────────────────────────────────────────────────────────────
const _kDrawerBg = Color(0xFF061510);
const _kCardBg = Color(0xFF0D2B1A);
const _kBorderColor = Color(0xFF1E4C28);
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF4A6E4A);
const _kNavText = Color(0xFF8AAA8A);
const _kActiveText = Colors.white;

class AgricultureDrawer extends StatelessWidget {
  final AgricultureSection selectedSection;
  final ValueChanged<AgricultureSection> onSectionSelected;
  final VoidCallback onClose;
  final VoidCallback onHome;
  final VoidCallback onLogout;

  const AgricultureDrawer({
    super.key,
    required this.selectedSection,
    required this.onSectionSelected,
    required this.onClose,
    required this.onHome,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 252,
      decoration: const BoxDecoration(
        color: _kDrawerBg,
        border: Border(right: BorderSide(color: _kBorderColor, width: 0.5)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DrawerHeader(onClose: onClose),
            const SizedBox(height: 28),
            _SectionLabel('AGRICULTURE TOOLS'),
            const SizedBox(height: 6),
            _NavItem(
              icon: Icons.chat_bubble_outline_rounded,
              label: 'AI Chat',
              section: AgricultureSection.chatAI,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.chartLine,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Crop Yield Prediction',
              section: AgricultureSection.cropYieldPrediction,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.searchengin,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Disease Detection',
              section: AgricultureSection.diseaseDetection,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.seedling,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Crop Recommendation',
              section: AgricultureSection.cropRecommendation,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.flask,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Fertilizer Optimizer',
              section: AgricultureSection.fertilizerOptimizer,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.droplet,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Irrigation Type',
              section: AgricultureSection.irrigationTypeRecommendation,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.appleWhole,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Fruit Type',
              section: AgricultureSection.fruitTypePrediction,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.objectGroup,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Fruit Ripeness',
              section: AgricultureSection.fruitRipenessDetection,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            const Spacer(),
            _BottomItem(
              icon: Icons.home_outlined,
              label: 'Home',
              onTap: onHome,
            ),
            const SizedBox(height: 8),
            _LogoutItem(onTap: onLogout),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ── Header: logo + close button ──────────────────────────────────
class _DrawerHeader extends StatelessWidget {
  final VoidCallback onClose;
  const _DrawerHeader({required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 14, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'assets/images/menu agromind.png',
            height: 38,
            fit: BoxFit.contain,
          ),
          const Spacer(),
          GestureDetector(
            onTap: onClose,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: _kCardBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _kBorderColor, width: 1),
              ),
              child: const Icon(
                Icons.close_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Section label ────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        text,
        style: GoogleFonts.dmSans(
          color: _kSubtle,
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}

// ── Navigation item ──────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData? icon;
  final Widget? iconWidget;
  final String label;
  final AgricultureSection? section;
  final AgricultureSection selectedSection;
  final ValueChanged<AgricultureSection> onTap;

  const _NavItem({
    this.icon,
    this.iconWidget,
    required this.label,
    required this.section,
    required this.selectedSection,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = section != null && section == selectedSection;
    return GestureDetector(
      onTap: section != null ? () => onTap(section!) : null,
      child: Container(
        height: 42,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? _kPrimary.withValues(alpha: 0.10)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            // Active indicator bar
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 3,
              height: isSelected ? 24 : 0,
              decoration: BoxDecoration(
                color: _kPrimary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            if (iconWidget != null)
              iconWidget!
            else
              Icon(
                icon,
                size: 17,
                color: isSelected ? _kActiveText : _kNavText,
              ),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.dmSans(
                color: isSelected ? _kActiveText : _kNavText,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Bottom items ─────────────────────────────────────────────────
class _BottomItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _BottomItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        onTap();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        child: Row(
          children: [
            Icon(icon, size: 18, color: _kNavText),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.dmSans(color: _kNavText, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogoutItem extends StatelessWidget {
  final VoidCallback onTap;
  const _LogoutItem({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _kBorderColor, width: 1),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.logout_rounded,
              size: 18,
              color: Color(0xFFEF5350),
            ),
            const SizedBox(width: 12),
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
    );
  }
}
