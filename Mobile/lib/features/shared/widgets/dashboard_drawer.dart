/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../dependency_injection.dart' show currentUserProvider;


// ────────────────────────────────────────────────────────────────
// Sections available in the dashboard navigation
// ────────────────────────────────────────────────────────────────
enum DashboardSection {
  overview,
  analytics,
  profileSettings,
  agricultureAI,
  aquacultureAI,
  weatherAI,
  energyAI,
  admin,
}

// ────────────────────────────────────────────────────────────────
// Design constants
// ────────────────────────────────────────────────────────────────
const _kDrawerBg = Color(0xFF061510);
const _kCardBg = Color(0xFF0D2B1A);
const _kBorderColor = Color(0xFF1E4C28);
const _kPrimary = Color(0xFF4CAF50);
const _kSubtle = Color(0xFF4A6E4A);
const _kNavText = Color(0xFF8AAA8A);
const _kActiveText = Colors.white;

class DashboardDrawer extends ConsumerWidget {
  final DashboardSection selectedSection;
  final ValueChanged<DashboardSection> onSectionSelected;
  final VoidCallback onClose;
  final VoidCallback onHome;
  final VoidCallback onLogout;

  const DashboardDrawer({
    super.key,
    required this.selectedSection,
    required this.onSectionSelected,
    required this.onClose,
    required this.onHome,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserProvider);
    final isAdmin = userAsync.valueOrNull?.isAdmin ?? false;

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
            _SectionLabel('MENU'),
            const SizedBox(height: 6),
            _NavItem(
              icon: Icons.grid_view_rounded,
              label: 'Overview',
              section: DashboardSection.overview,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              icon: Icons.bar_chart_rounded,
              label: 'Analytics',
              section: DashboardSection.analytics,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              icon: Icons.person_outline_rounded,
              label: 'Profile & Settings',
              section: DashboardSection.profileSettings,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            if (isAdmin)
              _NavItem(
                icon: Icons.shield_outlined,
                label: 'Admin Panel',
                section: DashboardSection.admin,
                selectedSection: selectedSection,
                onTap: onSectionSelected,
              ),
            const SizedBox(height: 24),
            _SectionLabel('AI MODULES'),
            const SizedBox(height: 6),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.seedling,
                size: 15,
                color: _kPrimary,
              ),
              label: 'Agriculture AI',
              section: DashboardSection.agricultureAI,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.fish,
                size: 15,
                color: Color(0xFF29B6F6),
              ),
              label: 'Aquaculture AI',
              section: DashboardSection.aquacultureAI,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              iconWidget: const FaIcon(
                FontAwesomeIcons.cloud,
                size: 15,
                color: Color(0xFFFF8A65),
              ),
              label: 'Weather AI',
              section: DashboardSection.weatherAI,
              selectedSection: selectedSection,
              onTap: onSectionSelected,
            ),
            _NavItem(
              icon: Icons.bolt_rounded,
              iconColor: const Color(0xFFFFD740),
              label: 'Energy AI',
              section: DashboardSection.energyAI,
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
          // AgroMind logo image
          Image.asset(
            'assets/images/menu agromind.png',
            height: 38,
            fit: BoxFit.contain,
          ),
          const Spacer(),
          // Collapse / close button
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
                Icons.chevron_left_rounded,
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

// ── Section label (MENU / AI MODULES) ────────────────────────────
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

// ── Navigation item ───────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData? icon;
  final Widget? iconWidget;
  final Color? iconColor;
  final String label;
  final DashboardSection section;
  final DashboardSection selectedSection;
  final ValueChanged<DashboardSection> onTap;

  const _NavItem({
    this.icon,
    this.iconWidget,
    this.iconColor,
    required this.label,
    required this.section,
    required this.selectedSection,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = section == selectedSection;
    return GestureDetector(
      onTap: () => onTap(section),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1A3D24) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            // Active-state indicator bar
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: isSelected ? 3 : 0,
              height: 20,
              decoration: BoxDecoration(
                color: _kPrimary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(width: isSelected ? 8 : 11),
            // Icon
            SizedBox(
              width: 18,
              child: Center(
                child:
                    icon != null
                        ? Icon(
                          icon,
                          size: 17,
                          color:
                              isSelected ? _kPrimary : (iconColor ?? _kNavText),
                        )
                        : iconWidget,
              ),
            ),
            const SizedBox(width: 10),
            // Label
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: _kNavText, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.dmSans(
                color: _kNavText,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Logout item ───────────────────────────────────────────────────
class _LogoutItem extends StatelessWidget {
  final VoidCallback onTap;
  const _LogoutItem({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF5C2A2A), width: 1),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.logout_rounded,
              color: Color(0xFFEF5350),
              size: 18,
            ),
            const SizedBox(width: 12),
            Text(
              'Logout',
              style: GoogleFonts.dmSans(
                color: const Color(0xFFEF5350),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
