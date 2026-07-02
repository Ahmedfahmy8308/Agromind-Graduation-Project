/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

// ────────────────────────────────────────────────────────────────
// Sections available in the aquaculture navigation
// ────────────────────────────────────────────────────────────────
enum AquacultureSection {
  chatAI,
  fishDiseaseDetection,
  fishTypePrediction,
  fishGrowthPrediction,
  waterQualityPrediction,
  shrimpDiseaseDetection,
  fishStockElimination,
  shrimpStockElimination,
}

// ────────────────────────────────────────────────────────────────
// Design constants — aquaculture teal/navy theme
// ────────────────────────────────────────────────────────────────
const _kDrawerBg = Color(0xFF040D14);
const _kCardBg = Color(0xFF0D1E2A);
const _kBorderColor = Color(0xFF1A3848);
const _kPrimary = Color(0xFF00B4D8);
const _kSubtle = Color(0xFF2A5D6E);
const _kNavText = Color(0xFF4A7A8A);
const _kActiveText = Colors.white;

class AquacultureDrawer extends StatelessWidget {
  final AquacultureSection selectedSection;
  final ValueChanged<AquacultureSection> onSectionSelected;
  final VoidCallback onClose;
  final VoidCallback onHome;
  final VoidCallback onLogout;

  const AquacultureDrawer({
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
            _SectionLabel('AQUACULTURE TOOLS'),
            const SizedBox(height: 6),
            _NavItem(
              iconWidget: const Icon(
                Icons.chat_bubble_outline_rounded,
                size: 15,
                color: _kPrimary,
              ),
              label: 'AI Chat',
              section: AquacultureSection.chatAI,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const Icon(
                Icons.healing_outlined,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Fish Disease Detection',
              section: AquacultureSection.fishDiseaseDetection,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.fishFins,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Fish Type Prediction',
              section: AquacultureSection.fishTypePrediction,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.chartLine,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Fish Growth Prediction',
              section: AquacultureSection.fishGrowthPrediction,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const Icon(
                Icons.water_drop_outlined,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Water Quality Prediction',
              section: AquacultureSection.waterQualityPrediction,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.shrimp,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Shrimp Disease Detection',
              section: AquacultureSection.shrimpDiseaseDetection,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.fish,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Fish Stock Estimation',
              section: AquacultureSection.fishStockElimination,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.shrimp,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Shrimp Stock Estimation',
              section: AquacultureSection.shrimpStockElimination,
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

// ── Header: logo + collapse button ───────────────────────────────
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

// ── Navigation item (agriculture left-bar style) ──────────────────────────────────
class _NavItem extends StatelessWidget {
  final Widget? iconWidget;
  final String label;
  final AquacultureSection section;
  final AquacultureSection selectedSection;
  final ValueChanged<AquacultureSection> onTap;

  const _NavItem({
    this.iconWidget,
    required this.label,
    required this.section,
    required this.selectedSection,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = section == selectedSection;
    return GestureDetector(
      onTap: () => onTap(section),
      child: Container(
        height: 42,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        decoration: BoxDecoration(
          color:
              isActive ? _kPrimary.withValues(alpha: 0.10) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            // Active indicator bar
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 3,
              height: isActive ? 24 : 0,
              decoration: BoxDecoration(
                color: _kPrimary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 22,
              child: Center(
                child:
                    iconWidget ??
                    const Icon(
                      Icons.circle_outlined,
                      color: _kNavText,
                      size: 17,
                    ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.dmSans(
                  color: isActive ? _kActiveText : _kNavText,
                  fontSize: 13,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Bottom item (Home) ────────────────────────────────────────────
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
            Icon(icon, color: _kNavText, size: 17),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.dmSans(
                color: _kNavText,
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Logout item ──────────────────────────────────────────────────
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
            const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 17),
            const SizedBox(width: 10),
            Text(
              'Logout',
              style: GoogleFonts.dmSans(
                color: Colors.redAccent,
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
