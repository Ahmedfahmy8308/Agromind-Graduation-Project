/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'widgets/energy_drawer.dart';
import '../../chatbot/presentation/screens/chat_screen.dart';
import 'screens/solar_power_forcast.dart';
import 'screens/farm_energy_consumption.dart';

/// Energy dashboard shell. Holds the [EnergyDrawer] and swaps the
/// visible page based on [EnergySection] selection.
class EnergyDashboardScreen extends StatefulWidget {
  const EnergyDashboardScreen({
    super.key,
    this.openChatOnLaunch = false,
    this.conversationId,
  });

  final bool openChatOnLaunch;
  final String? conversationId;

  @override
  State<EnergyDashboardScreen> createState() => _EnergyDashboardScreenState();
}

class _EnergyDashboardScreenState extends State<EnergyDashboardScreen> {
  late EnergySection _section;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _section = widget.openChatOnLaunch
        ? EnergySection.chatAI
        : EnergySection.solarForecast;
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
      case EnergySection.chatAI:
        return ChatScreen(
          topic: 'energy',
          conversationId: widget.conversationId,
          onHome: () => context.go('/dashboard'),
          onLogout: () => context.go('/login'),
          onBack: () => setState(() => _section = EnergySection.solarForecast),
        );
      case EnergySection.solarForecast:
        return SolarPowerForcast(onMenuTap: _openDrawer);
      case EnergySection.consumptionPrediction:
        return FarmEnergyConsumptionScreen(onMenuTap: _openDrawer);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFA98B7D),
      drawer: EnergyDrawer(
        selectedSection: _section,
        onSectionSelected: (section) {
          setState(() => _section = section);
          _closeDrawer();
        },
        onClose: _closeDrawer,
        onHome: () => context.go('/dashboard'),
        onLogout: () => context.go('/login'),
      ),
      body: _buildCurrentPage(),
    );
  }
}
