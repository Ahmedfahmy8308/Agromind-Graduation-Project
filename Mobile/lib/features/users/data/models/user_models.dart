/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
class RegularUserProfile {
  final int id;
  final String userId;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String? organization;
  final String? bio;
  final String? profileImageUrl;
  final bool isVerified;
  final DateTime createdDate;

  RegularUserProfile({
    required this.id,
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.organization,
    this.bio,
    this.profileImageUrl,
    required this.isVerified,
    required this.createdDate,
  });

  factory RegularUserProfile.fromJson(Map<String, dynamic> json) {
    return RegularUserProfile(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'],
      organization: json['organization'],
      bio: json['bio'],
      profileImageUrl: json['profileImageUrl'],
      isVerified: json['isVerified'] ?? false,
      createdDate: DateTime.parse(json['createdDate']),
    );
  }
}

class FarmerStats {
  final int agriculturePredictions;
  final int aquaculturePredictions;
  final int weatherPredictions;
  final int energyPredictions;
  final int conversations;
  final int totalPredictions;

  FarmerStats({
    required this.agriculturePredictions,
    required this.aquaculturePredictions,
    required this.weatherPredictions,
    required this.energyPredictions,
    required this.conversations,
    required this.totalPredictions,
  });

  factory FarmerStats.fromJson(Map<String, dynamic> json) {
    return FarmerStats(
      agriculturePredictions: json['agriculturePredictions'] ?? 0,
      aquaculturePredictions: json['aquaculturePredictions'] ?? 0,
      weatherPredictions: json['weatherPredictions'] ?? 0,
      energyPredictions: json['energyPredictions'] ?? 0,
      conversations: json['conversations'] ?? 0,
      totalPredictions: json['totalPredictions'] ?? 0,
    );
  }
}
