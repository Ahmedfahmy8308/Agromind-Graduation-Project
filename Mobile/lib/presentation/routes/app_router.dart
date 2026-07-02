/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:go_router/go_router.dart';
import '../../features/aquaculture/presentation/aquaculture_dashboard_screen.dart';
import '../../features/agriculture/presentation/agriculture_dashboard_screen.dart';
import '../../features/weather/presentation/weather_dashboard_screen.dart';
import '../../features/energy/presentation/energy_dashboard_screen.dart';
import '../../features/chatbot/presentation/screens/chat_theme_hub_screen.dart';
import '../../features/shared/presentation/screens/dashboard_screen.dart';
import '../../features/shared/presentation/screens/home_screen.dart';
import '../../features/users/presentation/screens/profile_screen.dart';
import '../../features/shared/presentation/screens/settings_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/verify_email_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/shared/presentation/screens/splash_screen.dart';
import '../../features/shared/presentation/screens/onboarding_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      // Splash Screen Route
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),

      // Onboarding Route
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Authentication Routes
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/verify-email',
        builder: (context, state) {
          final q = state.uri.queryParameters;
          return VerifyEmailScreen(
            email: q['email'] ?? '',
            userId: q['userId'],
            token: q['token'],
            mode: q['mode'],
          );
        },
      ),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) {
          final q = state.uri.queryParameters;
          return ResetPasswordScreen(
            email: q['email'] ?? '',
            token: q['token'],
          );
        },
      ),

      // Home landing page (post-login)
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const HomeScreen(),
      ),

      // Full platform overview dashboard shell
      GoRoute(
        path: '/overview',
        builder: (context, state) => const DashboardScreen(),
      ),

      // Aquaculture Routes
      GoRoute(
        path: '/aquaculture',
        builder: (context, state) {
          final q = state.uri.queryParameters;
          return AquacultureDashboardScreen(
            openChatOnLaunch: q['chat'] == '1',
            conversationId: q['conversationId'],
          );
        },
      ),

      // Agriculture Routes
      GoRoute(
        path: '/agriculture',
        builder: (context, state) {
          final q = state.uri.queryParameters;
          return AgricultureDashboardScreen(
            openChatOnLaunch: q['chat'] == '1',
            conversationId: q['conversationId'],
          );
        },
      ),

      // Weather Routes
      GoRoute(
        path: '/weather/forecast',
        builder: (context, state) {
          final q = state.uri.queryParameters;
          return WeatherDashboardScreen(
            openChatOnLaunch: q['chat'] == '1',
            conversationId: q['conversationId'],
          );
        },
      ),

      // Energy Routes
      GoRoute(
        path: '/energy/monitoring',
        builder: (context, state) {
          final q = state.uri.queryParameters;
          return EnergyDashboardScreen(
            openChatOnLaunch: q['chat'] == '1',
            conversationId: q['conversationId'],
          );
        },
      ),

      // Chatbot Route
      GoRoute(path: '/chat', builder: (context, state) => const ChatThemeHubScreen()),

      // Profile & Settings
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
