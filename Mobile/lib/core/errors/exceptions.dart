/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
/// Predictable client/API failure (optional catch in UI layers).
class AppException implements Exception {
  AppException([this.message]);
  final String? message;

  @override
  String toString() => message ?? 'AppException';
}
