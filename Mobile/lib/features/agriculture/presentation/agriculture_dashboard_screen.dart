/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'widgets/agriculture_drawer.dart';
import '../../chatbot/presentation/screens/chat_screen.dart';
import 'screens/crop_yield_prediction_screen.dart';
import 'screens/disease_detection_screen.dart';
import 'screens/crop_recommendation_screen.dart';
import 'screens/fertilizer_optimizer_screen.dart';
import 'screens/irrigation_type_recommendation_screen.dart';
import 'screens/fruit_type_prediction_screen.dart';
import 'screens/fruit_ripeness_detection_screen.dart';

/// Agriculture dashboard shell. Holds the [AgricultureDrawer] and swaps the
/// visible page based on [AgricultureSection] selection.
class AgricultureDashboardScreen extends StatefulWidget {
  const AgricultureDashboardScreen({
    super.key,
    this.openChatOnLaunch = false,
    this.conversationId,
  });

  final bool openChatOnLaunch;
  final String? conversationId;

  @override
  State<AgricultureDashboardScreen> createState() =>
      _AgricultureDashboardScreenState();
}

class _AgricultureDashboardScreenState
    extends State<AgricultureDashboardScreen> {
  late AgricultureSection _section;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _section = widget.openChatOnLaunch
        ? AgricultureSection.chatAI
        : AgricultureSection.cropYieldPrediction;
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
      case AgricultureSection.chatAI:
        return ChatScreen(
          topic: 'agriculture',
          conversationId: widget.conversationId,
          onHome: () => context.go('/dashboard'),
          onLogout: () => context.go('/login'),
          onBack:
              () => setState(
                () => _section = AgricultureSection.cropYieldPrediction,
              ),
        );
      case AgricultureSection.cropYieldPrediction:
        return CropYieldPredictionScreen(onMenuTap: _openDrawer);
      case AgricultureSection.diseaseDetection:
        return DiseaseDetectionScreen(onMenuTap: _openDrawer);
      case AgricultureSection.cropRecommendation:
        return CropRecommendationScreen(onMenuTap: _openDrawer);
      case AgricultureSection.fertilizerOptimizer:
        return FertilizerOptimizerScreen(onMenuTap: _openDrawer);
      case AgricultureSection.irrigationTypeRecommendation:
        return IrrigationTypeRecommendationScreen(onMenuTap: _openDrawer);
      case AgricultureSection.fruitTypePrediction:
        return FruitTypePredictionScreen(onMenuTap: _openDrawer);
      case AgricultureSection.fruitRipenessDetection:
        return FruitRipenessDetectionScreen(onMenuTap: _openDrawer);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFF0A1F10),
      drawer: AgricultureDrawer(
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
