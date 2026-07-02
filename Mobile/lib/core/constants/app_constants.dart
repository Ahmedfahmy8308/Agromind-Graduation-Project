/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
/// Core backend (Agromind Core API). Override at build time, e.g.
/// `flutter run --dart-define=API_BASE_URL=http://192.168.1.50:5000`
///
/// For a physical Android device connected by USB, use adb reverse:
///   adb reverse tcp:5000 tcp:5000
///   flutter run -d <device-id> --dart-define=API_BASE_URL=http://127.0.0.1:5000
class AppConstants {
  AppConstants._();

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://agromind.ufuq-tech.com/backend/core',
  );
}
