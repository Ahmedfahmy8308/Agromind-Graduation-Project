/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/crop_yield_prediction_model.dart';

class CropYieldPredictionService {
  CropYieldPredictionService(this._api);
  final ApiClient _api;

  Future<CropYieldPredictionPredictResponse> predict(CropYieldPredictionRequest request) async {
    final response = await _api.post('/api/agriculture/crop-yield/predict', request.toJson());
    return CropYieldPredictionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<CropYieldPredictionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/agriculture/crop-yield/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => CropYieldPredictionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<CropYieldPredictionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
