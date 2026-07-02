/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../models/admin_models.dart';

class AdminService {
  final ApiClient _api;

  AdminService(this._api);

  Future<AdminDashboardStats> getAdminDashboardStats() async {
    final response = await _api.get('/api/admins/dashboard');
    return AdminDashboardStats.fromJson(asJsonMap(response));
  }

  Future<PagedUsersResult> getUsersList({
    int pageNumber = 1,
    int pageSize = 10,
    String? searchTerm,
    String? role,
  }) async {
    final Map<String, dynamic> params = {
      'pageNumber': pageNumber.toString(),
      'pageSize': pageSize.toString(),
      if (searchTerm != null && searchTerm.isNotEmpty) 'searchTerm': searchTerm,
      if (role != null && role.isNotEmpty) 'role': role,
    };
    final q = Uri(queryParameters: params);
    final response = await _api.get('/api/admins/users?${q.query}');
    return PagedUsersResult.fromJson(asJsonMap(response));
  }

  Future<UserStatsResponse> getUserStats(String userId) async {
    final response = await _api.get('/api/admins/users/$userId/stats');
    return UserStatsResponse.fromJson(asJsonMap(response));
  }

  Future<bool> toggleUserActive(String userId) async {
    final response = await _api.post('/api/admins/users/$userId/toggle-active', <String, dynamic>{});
    final map = asJsonMap(response);
    return map['isActive'] == true;
  }
}
