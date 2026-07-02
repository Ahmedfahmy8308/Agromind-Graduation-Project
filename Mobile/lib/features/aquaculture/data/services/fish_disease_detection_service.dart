/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/fish_disease_detection_model.dart';

class FishDiseaseDetectionService {
  FishDiseaseDetectionService(this._api);
  final ApiClient _api;

  Future<FishDiseaseDetectionPredictResponse> predict(String imagePath) async {
    final response = await _api.uploadFile('/api/aquaculture/fish-disease/predict', imagePath, fieldName: 'image');
    return FishDiseaseDetectionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<FishDiseaseDetectionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/aquaculture/fish-disease/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => FishDiseaseDetectionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<FishDiseaseDetectionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
