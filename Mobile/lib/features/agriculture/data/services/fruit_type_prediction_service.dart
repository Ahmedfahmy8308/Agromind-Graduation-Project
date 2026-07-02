/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/fruit_type_prediction_model.dart';

class FruitTypePredictionService {
  FruitTypePredictionService(this._api);
  final ApiClient _api;

  Future<FruitTypePredictionPredictResponse> predict(String imagePath) async {
    final response = await _api.uploadFile('/api/agriculture/fruit-type/predict', imagePath, fieldName: 'image');
    return FruitTypePredictionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<FruitTypePredictionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/agriculture/fruit-type/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => FruitTypePredictionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<FruitTypePredictionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
