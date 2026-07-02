/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class RegisterRequest {
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String phoneNumber;

  RegisterRequest({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() => {
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
        'phoneNumber': phoneNumber,
      };
}

class LoginRequest {
  final String email;
  final String password;
  final bool? rememberMe;

  LoginRequest({
    required this.email,
    required this.password,
    this.rememberMe,
  });

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
        if (rememberMe != null) 'rememberMe': rememberMe,
      };
}

class AuthResponse {
  final String userId;
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final String? token;
  final String? refreshToken;
  final DateTime expiresAt;
  final String role;
  final bool sessionsInvalidated;
  final DateTime? lastLoginDate;
  final String sessionId;
  final int activeSessionsCount;
  final bool isNewSession;
  final String? currentDeviceName;
  final String? currentLocation;

  AuthResponse({
    required this.userId,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.token,
    this.refreshToken,
    required this.expiresAt,
    required this.role,
    required this.sessionsInvalidated,
    this.lastLoginDate,
    required this.sessionId,
    required this.activeSessionsCount,
    required this.isNewSession,
    this.currentDeviceName,
    this.currentLocation,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    DateTime parseDt(dynamic v) {
      if (v == null) return DateTime.now().toUtc();
      final s = v.toString();
      return DateTime.tryParse(s)?.toUtc() ?? DateTime.now().toUtc();
    }

    final sid = json['sessionId'];
    final sessionStr = sid == null ? '' : sid.toString();

    return AuthResponse(
      userId: json['userId']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      firstName: json['firstName']?.toString() ?? '',
      lastName: json['lastName']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      token: json['token']?.toString(),
      refreshToken: json['refreshToken']?.toString(),
      expiresAt: parseDt(json['expiresAt']),
      role: json['role']?.toString() ?? '',
      sessionsInvalidated: json['sessionsInvalidated'] == true,
      lastLoginDate:
          json['lastLoginDate'] != null ? DateTime.tryParse(json['lastLoginDate'].toString()) : null,
      sessionId: sessionStr,
      activeSessionsCount: (json['activeSessionsCount'] as num?)?.toInt() ?? 0,
      isNewSession: json['isNewSession'] == true,
      currentDeviceName: json['currentDeviceName']?.toString(),
      currentLocation: json['currentLocation']?.toString(),
    );
  }
}
