/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/fruit_ripeness_prediction_model.dart';

class FruitRipenessPredictionService {
  FruitRipenessPredictionService(this._api);
  final ApiClient _api;

  Future<FruitRipenessPredictionPredictResponse> predict(String imagePath) async {
    final response = await _api.uploadFile('/api/agriculture/fruit-ripeness/predict', imagePath, fieldName: 'image');
    return FruitRipenessPredictionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<FruitRipenessPredictionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/agriculture/fruit-ripeness/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => FruitRipenessPredictionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<FruitRipenessPredictionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
