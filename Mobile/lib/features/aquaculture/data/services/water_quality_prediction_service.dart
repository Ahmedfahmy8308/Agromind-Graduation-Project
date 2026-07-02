/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/water_quality_prediction_model.dart';

class WaterQualityPredictionService {
  WaterQualityPredictionService(this._api);
  final ApiClient _api;

  Future<WaterQualityPredictionPredictResponse> predict(WaterQualityPredictionRequest request) async {
    final response = await _api.post('/api/aquaculture/water-quality/predict', request.toJson());
    return WaterQualityPredictionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<WaterQualityPredictionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/aquaculture/water-quality/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => WaterQualityPredictionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<WaterQualityPredictionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
