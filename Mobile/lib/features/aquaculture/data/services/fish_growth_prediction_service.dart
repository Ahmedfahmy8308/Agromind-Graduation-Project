/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/fish_growth_prediction_model.dart';

class FishGrowthPredictionService {
  FishGrowthPredictionService(this._api);
  final ApiClient _api;

  Future<FishGrowthPredictionPredictResponse> predict(FishGrowthPredictionRequest request) async {
    final response = await _api.post('/api/aquaculture/fish-growth/predict', request.toJson());
    return FishGrowthPredictionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<FishGrowthPredictionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/aquaculture/fish-growth/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => FishGrowthPredictionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<FishGrowthPredictionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
