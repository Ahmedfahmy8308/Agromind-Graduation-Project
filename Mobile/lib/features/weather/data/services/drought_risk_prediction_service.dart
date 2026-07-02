/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/drought_risk_prediction_model.dart';

class DroughtRiskPredictionService {
  DroughtRiskPredictionService(this._api);
  final ApiClient _api;

  Future<DroughtRiskPredictionPredictResponse> predict(DroughtRiskPredictionRequest request) async {
    final response = await _api.post('/api/weather/drought-risk/predict', request.toJson());
    return DroughtRiskPredictionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<DroughtRiskPredictionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/weather/drought-risk/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => DroughtRiskPredictionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<DroughtRiskPredictionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
