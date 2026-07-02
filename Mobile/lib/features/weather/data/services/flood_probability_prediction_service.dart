/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/flood_probability_prediction_model.dart';

class FloodProbabilityPredictionService {
  FloodProbabilityPredictionService(this._api);
  final ApiClient _api;

  Future<FloodProbabilityPredictionPredictResponse> predict(FloodProbabilityPredictionRequest request) async {
    final response = await _api.post('/api/weather/flood-probability/predict', request.toJson());
    return FloodProbabilityPredictionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<FloodProbabilityPredictionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/weather/flood-probability/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => FloodProbabilityPredictionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<FloodProbabilityPredictionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
