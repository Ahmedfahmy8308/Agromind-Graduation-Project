/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../models/auth_models.dart';
import '../../../users/data/models/admin_models.dart';

/// Calls Agromind Core API `/api/auth/*`. Session uses HTTP-only cookies via [ApiClient].
class AuthService {
  AuthService(this._api);

  final ApiClient _api;

  Future<void> register(RegisterRequest request) async {
    await _api.post('/api/auth/register', request.toJson());
  }

  Future<AuthResponse> login(LoginRequest request) async {
    final raw = await _api.post('/api/auth/login', request.toJson());
    return AuthResponse.fromJson(asJsonMap(raw));
  }

  Future<void> logout() async {
    try {
      await _api.post('/api/auth/logout', <String, dynamic>{});
    } finally {
      _api.clearAuthToken();
    }
  }

  /// Always succeeds with 200 from API (no email enumeration).
  Future<void> forgotPassword(String email) async {
    await _api.post('/api/auth/forgot-password', <String, dynamic>{'email': email.trim()});
  }

  /// Email link: `GET /api/auth/confirm?userId=&token=` (token URL-safe from query).
  Future<void> confirmEmail({required String userId, required String token}) async {
    final q = Uri(queryParameters: {'userId': userId, 'token': token});
    await _api.get('/api/auth/confirm?${q.query}');
  }

  Future<void> resendConfirmationEmail(String email) async {
    final e = Uri.encodeQueryComponent(email.trim());
    await _api.post('/api/auth/resend-confirmation?email=$e', <String, dynamic>{});
  }

  /// Resets password via token from forgot-password email.
  Future<void> resetPassword({
    required String email,
    required String token,
    required String newPassword,
    required String confirmPassword,
  }) async {
    await _api.post('/api/auth/reset-password', <String, dynamic>{
      'email': email.trim(),
      'token': token.trim(),
      'newPassword': newPassword,
      'confirmPassword': confirmPassword,
    });
  }

  Future<CurrentUser> getCurrentUser() async {
    final raw = await _api.get('/api/auth/me');
    return CurrentUser.fromJson(asJsonMap(raw));
  }
}
