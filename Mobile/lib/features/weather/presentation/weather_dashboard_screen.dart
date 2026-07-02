/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'widgets/weather_drawer.dart';
import '../../chatbot/presentation/screens/chat_screen.dart';
import 'screens/weather_forecast_screen.dart';
import 'screens/drought_risk_index_screen.dart';
import 'screens/flood_probability_prediction_screen.dart';
import 'screens/rainfall_intensity_screen.dart';

/// Weather dashboard shell. Holds the [WeatherDrawer] and swaps the
/// visible page based on [WeatherSection] selection.
class WeatherDashboardScreen extends StatefulWidget {
  const WeatherDashboardScreen({
    super.key,
    this.openChatOnLaunch = false,
    this.conversationId,
  });

  final bool openChatOnLaunch;
  final String? conversationId;

  @override
  State<WeatherDashboardScreen> createState() => _WeatherDashboardScreenState();
}

class _WeatherDashboardScreenState extends State<WeatherDashboardScreen> {
  late WeatherSection _section;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _section = widget.openChatOnLaunch
        ? WeatherSection.chatAI
        : WeatherSection.floodProbability;
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }

  void _openDrawer() => _scaffoldKey.currentState?.openDrawer();
  void _closeDrawer() => _scaffoldKey.currentState?.closeDrawer();

  Widget _buildCurrentPage() {
    switch (_section) {
      case WeatherSection.chatAI:
        return ChatScreen(
          topic: 'weather',
          conversationId: widget.conversationId,
          onHome: () => context.go('/dashboard'),
          onLogout: () => context.go('/login'),
          onBack:
              () => setState(() => _section = WeatherSection.floodProbability),
        );
      case WeatherSection.shortTermPrediction:
        return WeatherForecastScreen(onMenuTap: _openDrawer);
      case WeatherSection.droughtRiskIndex:
        return DroughtRiskIndexScreen(onMenuTap: _openDrawer);
      case WeatherSection.floodProbability:
        return FloodProbabilityPredictionScreen(onMenuTap: _openDrawer);
      case WeatherSection.rainfallIntensity:
        return RainfallIntensityScreen(onMenuTap: _openDrawer);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFC4A07A),
      drawer: WeatherDrawer(
        selectedSection: _section,
        onSectionSelected: (s) {
          setState(() => _section = s);
          _closeDrawer();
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
