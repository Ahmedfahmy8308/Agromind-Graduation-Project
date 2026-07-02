/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/shrimp_stock_elimination_model.dart';

class ShrimpStockEliminationService {
  ShrimpStockEliminationService(this._api);
  final ApiClient _api;

  Future<ShrimpStockEliminationPredictResponse> predict(String imagePath) async {
    final response = await _api.uploadFile('/api/aquaculture/shrimp-stock-elimination/predict', imagePath, fieldName: 'image');
    return ShrimpStockEliminationPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<ShrimpStockEliminationHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/aquaculture/shrimp-stock-elimination/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => ShrimpStockEliminationHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<ShrimpStockEliminationHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }
}
