/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ────────────────────────────────────────────────────────────────
// Sections available in the energy navigation
// ────────────────────────────────────────────────────────────────
enum EnergySection { chatAI, solarForecast, consumptionPrediction }

// ────────────────────────────────────────────────────────────────
// Design constants — energy amber theme
// ────────────────────────────────────────────────────────────────
const _kDrawerBg = Color(0xFF784D39);
const _kCardBg = Color(0xFF875D48);
const _kBorderColor = Color(0xFF9A735E);
const _kPrimary = Color(0xFFC9A47F);
const _kNavText = Color(0xFFE8DCCF);

class EnergyDrawer extends StatelessWidget {
  final EnergySection selectedSection;
  final ValueChanged<EnergySection> onSectionSelected;
  final VoidCallback onClose;
  final VoidCallback onHome;
  final VoidCallback onLogout;

  const EnergyDrawer({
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
            _SectionLabel('ENERGY TOOLS'),
            const SizedBox(height: 8),
            _NavItem(
              icon: Icons.chat_bubble_outline_rounded,
              label: 'AI Chat',
              isSelected: selectedSection == EnergySection.chatAI,
              onTap: () => onSectionSelected(EnergySection.chatAI),
            ),
            _NavItem(
              icon: Icons.solar_power_outlined,
              label: 'Solar Forecast',
              isSelected: selectedSection == EnergySection.solarForecast,
              onTap: () => onSectionSelected(EnergySection.solarForecast),
            ),
            _NavItem(
              icon: Icons.bolt_rounded,
              label: 'Farm Consumption',
              isSelected:
                  selectedSection == EnergySection.consumptionPrediction,
              onTap:
                  () => onSectionSelected(EnergySection.consumptionPrediction),
            ),
            const Spacer(),
            Container(height: 0.5, color: _kBorderColor),
            const SizedBox(height: 8),
            _BottomAction(
              icon: Icons.home_outlined,
              label: 'Home',
              color: _kNavText,
              onTap: onHome,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
              child: GestureDetector(
                onTap: onLogout,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: _kBorderColor),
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
          ],
        ),
      ),
    );
  }
}

// ── Private helpers ────────────────────────────────────────────

class _DrawerHeader extends StatelessWidget {
  final VoidCallback onClose;
  const _DrawerHeader({required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Padding(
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
            onTap: onClose,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: _kCardBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _kBorderColor),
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

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Row(
        children: [
          // const Icon(Icons.bolt_rounded, color: _kNavText, size: 14),
          // const SizedBox(width: 6),
          Text(
            text,
            style: GoogleFonts.dmSans(
              color: _kNavText,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? _kPrimary.withValues(alpha: 0.15)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border:
              isSelected
                  ? Border.all(color: _kPrimary.withValues(alpha: 0.35))
                  : null,
        ),
        child: Row(
          children: [
            Icon(icon, size: 17, color: isSelected ? _kPrimary : _kNavText),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.dmSans(
                  color: isSelected ? Colors.white : _kNavText,
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _BottomAction({
    required this.icon,
    required this.label,
    required this.color,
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 17, color: color),
            const SizedBox(width: 10),
            Text(label, style: GoogleFonts.dmSans(color: color, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
