/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/dashboard_drawer.dart';
import '../../widgets/module_options_sheet.dart';
import 'overview_screen.dart';
import '../../../users/presentation/screens/profile_screen.dart';
import 'analytics_screen.dart';
import '../../../users/presentation/screens/admin/admin_dashboard_screen.dart';


/// Top-level dashboard shell. Holds the [DashboardDrawer] and swaps the
/// visible page based on [DashboardSection] selection.
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  DashboardSection _section = DashboardSection.overview;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
  }

  void _openDrawer() => _scaffoldKey.currentState?.openDrawer();
  void _closeDrawer() => _scaffoldKey.currentState?.closeDrawer();

  Widget _buildCurrentPage() {
    switch (_section) {
      case DashboardSection.overview:
        return OverviewScreen(onMenuTap: _openDrawer);
      case DashboardSection.analytics:
        return AnalyticsScreen(onMenuTap: _openDrawer);
      case DashboardSection.profileSettings:
        return ProfileScreen(onMenuTap: _openDrawer);
      case DashboardSection.admin:
        return AdminDashboardScreen(onMenuTap: _openDrawer);
      default:
        return _ComingSoonPage(section: _section, onMenuTap: _openDrawer);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFF0A1F10),
      drawer: DashboardDrawer(
        selectedSection: _section,
        onSectionSelected: (s) {
          _scaffoldKey.currentState?.closeDrawer();
          if (s == DashboardSection.agricultureAI) {
            showModuleOptions(
              context: context,
              title: 'Agriculture',
              modelsPath: '/agriculture',
              accentColor: const Color(0xFF4CAF50),
            );
            return;
          }
          if (s == DashboardSection.aquacultureAI) {
            showModuleOptions(
              context: context,
              title: 'Aquaculture',
              modelsPath: '/aquaculture',
              accentColor: const Color(0xFF29B6F6),
            );
            return;
          }
          if (s == DashboardSection.weatherAI) {
            showModuleOptions(
              context: context,
              title: 'Weather',
              modelsPath: '/weather/forecast',
              accentColor: const Color(0xFFFF8A65),
            );
            return;
          }
          if (s == DashboardSection.energyAI) {
            showModuleOptions(
              context: context,
              title: 'Energy',
              modelsPath: '/energy/monitoring',
              accentColor: const Color(0xFFFFCA28),
            );
            return;
          }
          setState(() => _section = s);
        },
        onClose: _closeDrawer,
        onHome: () {
          context.go('/dashboard');
        },
        onLogout: () {
          _closeDrawer();
          context.go('/login');
        },
      ),
      body: _buildCurrentPage(),
    );
  }
}

// ── Coming-soon placeholder ───────────────────────────────────────
class _ComingSoonPage extends StatelessWidget {
  final DashboardSection section;
  final VoidCallback onMenuTap;
  const _ComingSoonPage({required this.section, required this.onMenuTap});

  String get _label {
    switch (section) {
      case DashboardSection.analytics:
        return 'Analytics';
      case DashboardSection.agricultureAI:
        return 'Agriculture AI';
      case DashboardSection.aquacultureAI:
        return 'Aquaculture AI';
      case DashboardSection.weatherAI:
        return 'Weather AI';
      case DashboardSection.energyAI:
        return 'Energy AI';
      default:
        return 'This section';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1F10),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: onMenuTap,
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D2B1A),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFF1E4C28),
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.menu_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.construction_rounded,
                      color: Colors.white24,
                      size: 52,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '$_label\nComing Soon',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
