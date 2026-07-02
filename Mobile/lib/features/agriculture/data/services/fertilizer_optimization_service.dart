/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/fertilizer_optimization_model.dart';

class FertilizerOptimizationService {
  FertilizerOptimizationService(this._api);
  final ApiClient _api;

  Future<FertilizerOptimizationPredictResponse> predict(FertilizerOptimizationRequest request) async {
    final response = await _api.post('/api/agriculture/fertilizer-optimization/predict', request.toJson());
    return FertilizerOptimizationPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<FertilizerOptimizationHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/agriculture/fertilizer-optimization/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => FertilizerOptimizationHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<FertilizerOptimizationHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
