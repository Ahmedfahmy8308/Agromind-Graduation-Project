/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/solar_power_forecast_model.dart';

class SolarPowerForecastService {
  SolarPowerForecastService(this._api);
  final ApiClient _api;

  Future<SolarPowerForecastPredictResponse> predict(Object request) async {
    final response = await _api.post('/api/energy/solar-power/predict', request);
    return SolarPowerForecastPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<SolarPowerForecastHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/energy/solar-power/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => SolarPowerForecastHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<SolarPowerForecastHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
