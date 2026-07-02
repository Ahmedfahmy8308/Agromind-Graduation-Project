/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'widgets/aquaculture_drawer.dart';
import '../../chatbot/presentation/screens/chat_screen.dart';
import 'screens/fish_disease_detection_screen.dart';
import 'screens/fish_growth_prediction_screen.dart';
import 'screens/fish_type_prediction_screen.dart';
import 'screens/shrimp_disease_detection_screen.dart';
import 'screens/fish_stock_elimination_screen.dart';
import 'screens/shrimp_stock_elimination_screen.dart';
import 'screens/water_quality_prediction_screen.dart';

/// Aquaculture dashboard shell. Holds the [AquacultureDrawer] and swaps the
/// visible page based on [AquacultureSection] selection.
class AquacultureDashboardScreen extends StatefulWidget {
  const AquacultureDashboardScreen({
    super.key,
    this.openChatOnLaunch = false,
    this.conversationId,
  });

  final bool openChatOnLaunch;
  final String? conversationId;

  @override
  State<AquacultureDashboardScreen> createState() =>
      _AquacultureDashboardScreenState();
}

class _AquacultureDashboardScreenState
    extends State<AquacultureDashboardScreen> {
  late AquacultureSection _section;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _section = widget.openChatOnLaunch
        ? AquacultureSection.chatAI
        : AquacultureSection.fishDiseaseDetection;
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
      case AquacultureSection.chatAI:
        return ChatScreen(
          topic: 'aquaculture',
          conversationId: widget.conversationId,
          onHome: () => context.go('/dashboard'),
          onLogout: () => context.go('/login'),
          onBack:
              () => setState(
                () => _section = AquacultureSection.fishDiseaseDetection,
              ),
        );
      case AquacultureSection.fishDiseaseDetection:
        return FishDiseaseDetectionScreen(onMenuTap: _openDrawer);
      case AquacultureSection.fishTypePrediction:
        return FishTypePredictionScreen(onMenuTap: _openDrawer);
      case AquacultureSection.fishGrowthPrediction:
        return FishGrowthPredictionScreen(onMenuTap: _openDrawer);
      case AquacultureSection.waterQualityPrediction:
        return WaterQualityPredictionScreen(onMenuTap: _openDrawer);
      case AquacultureSection.shrimpDiseaseDetection:
        return ShrimpDiseaseDetectionScreen(onMenuTap: _openDrawer);
      case AquacultureSection.fishStockElimination:
        return FishStockEliminationScreen(onMenuTap: _openDrawer);
      case AquacultureSection.shrimpStockElimination:
        return ShrimpStockEliminationScreen(onMenuTap: _openDrawer);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFF06111A),
      drawer: AquacultureDrawer(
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
