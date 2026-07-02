/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/irrigation_management_model.dart';

class IrrigationManagementService {
  IrrigationManagementService(this._api);
  final ApiClient _api;

  Future<IrrigationManagementPredictResponse> predict(IrrigationManagementRequest request) async {
    final response = await _api.post('/api/agriculture/irrigation-management/predict', request.toJson());
    return IrrigationManagementPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<IrrigationManagementHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/agriculture/irrigation-management/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => IrrigationManagementHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<IrrigationManagementHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
