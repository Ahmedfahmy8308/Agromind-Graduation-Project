/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ────────────────────────────────────────────────────────────────
// Sections available in the weather navigation
// ────────────────────────────────────────────────────────────────
enum WeatherSection {
  chatAI,
  shortTermPrediction,
  droughtRiskIndex,
  floodProbability,
  rainfallIntensity,
}

// ────────────────────────────────────────────────────────────────
// Design constants — weather brownish-orange theme
// ────────────────────────────────────────────────────────────────
const _kDrawerBg = Color(0xFFa84e09);
const _kCardBg = Color(0xFFaf5c1d);
const _kBorderColor = Color(0xFFFF750B);
const _kPrimary = Color(0xFFFFB060);
const _kNavText = Color(0xFFBB8060);
const _kActiveText = Colors.white;
const _kSubtle = Color(0xFFc68c5f);

class WeatherDrawer extends StatelessWidget {
  final WeatherSection selectedSection;
  final ValueChanged<WeatherSection> onSectionSelected;
  final VoidCallback onClose;
  final VoidCallback onHome;
  final VoidCallback onLogout;

  const WeatherDrawer({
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
            _SectionLabel('WEATHER TOOLS'),
            const SizedBox(height: 6),
            _NavItem(
              iconWidget: const Icon(
                Icons.chat_bubble_outline_rounded,
                size: 15,
                color: _kPrimary,
              ),
              label: 'AI Chat',
              section: WeatherSection.chatAI,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const Icon(Icons.water, size: 18, color: _kPrimary),
              label: 'Flood Probability',
              section: WeatherSection.floodProbability,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const Icon(
                Icons.access_time_rounded,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Short-Term Prediction',
              section: WeatherSection.shortTermPrediction,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const Icon(
                Icons.dry_outlined,
                size: 16,
                color: _kPrimary,
              ),
              label: 'Drought Risk Index',
              section: WeatherSection.droughtRiskIndex,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const Icon(
                Icons.grain_rounded,
                size: 16,
                color: _kPrimary,
              ),
              label: 'Rainfall Intensity',
              section: WeatherSection.rainfallIntensity,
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
                border: Border.all(color: _kCardBg, width: 1),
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

// ── Section label ─────────────────────────────────────────────────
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

// ── Navigation item (agriculture-style animated left bar) ────────
class _NavItem extends StatelessWidget {
  final Widget? iconWidget;
  final String label;
  final WeatherSection section;
  final WeatherSection selectedSection;
  final ValueChanged<WeatherSection> onTap;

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
            // Animated left-side indicator bar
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
              width: 20,
              child: Center(
                child:
                    iconWidget ??
                    const Icon(
                      Icons.circle_outlined,
                      color: _kNavText,
                      size: 15,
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
            const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 18),
            const SizedBox(width: 12),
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
