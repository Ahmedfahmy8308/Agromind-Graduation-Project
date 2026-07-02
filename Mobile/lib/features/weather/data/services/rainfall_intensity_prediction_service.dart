/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/rainfall_intensity_prediction_model.dart';

class RainfallIntensityPredictionService {
  RainfallIntensityPredictionService(this._api);
  final ApiClient _api;

  Future<RainfallIntensityPredictionPredictResponse> predict(RainfallIntensityPredictionRequest request) async {
    final response = await _api.post('/api/weather/rainfall-intensity/predict', request.toJson());
    return RainfallIntensityPredictionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<RainfallIntensityPredictionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/weather/rainfall-intensity/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => RainfallIntensityPredictionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<RainfallIntensityPredictionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
