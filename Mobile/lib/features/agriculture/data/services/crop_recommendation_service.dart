/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/crop_recommendation_model.dart';

class CropRecommendationService {
  CropRecommendationService(this._api);
  final ApiClient _api;

  Future<CropRecommendationPredictResponse> predict(CropRecommendationRequest request) async {
    final response = await _api.post('/api/agriculture/crop-recommendation/predict', request.toJson());
    return CropRecommendationPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<CropRecommendationHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/agriculture/crop-recommendation/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => CropRecommendationHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<CropRecommendationHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
