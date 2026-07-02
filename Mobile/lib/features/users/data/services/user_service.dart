/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../models/user_models.dart';

class UserService {
  UserService(this._api);

  final ApiClient _api;

  Future<RegularUserProfile> getFarmerProfile() async {
    final response = await _api.get('/api/farmers/profile');
    return RegularUserProfile.fromJson(asJsonMap(response));
  }

  Future<void> updateFarmerProfile(Map<String, dynamic> updateData) async {
    await _api.put('/api/farmers/profile', updateData);
  }

  Future<FarmerStats> getMyStats() async {
    final response = await _api.get('/api/farmers/my-stats');
    return FarmerStats.fromJson(asJsonMap(response));
  }
}
