/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/shrimp_disease_detection_model.dart';

class ShrimpDiseaseDetectionService {
  ShrimpDiseaseDetectionService(this._api);
  final ApiClient _api;

  Future<ShrimpDiseaseDetectionPredictResponse> predict(String imagePath) async {
    final response = await _api.uploadFile('/api/aquaculture/shrimp-disease/predict', imagePath, fieldName: 'image');
    return ShrimpDiseaseDetectionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<ShrimpDiseaseDetectionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/aquaculture/shrimp-disease/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => ShrimpDiseaseDetectionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<ShrimpDiseaseDetectionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
