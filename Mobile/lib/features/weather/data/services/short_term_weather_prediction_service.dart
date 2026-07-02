/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/short_term_weather_prediction_model.dart';

class ShortTermWeatherPredictionService {
  ShortTermWeatherPredictionService(this._api);
  final ApiClient _api;

  Future<ShortTermWeatherPredictionPredictResponse> predict(Map<String, dynamic> request) async {
    final response = await _api.post('/api/weather/short-term-weather/predict', request);
    return ShortTermWeatherPredictionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<ShortTermWeatherPredictionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/weather/short-term-weather/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => ShortTermWeatherPredictionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<ShortTermWeatherPredictionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
