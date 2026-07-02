/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_json.dart';
import '../../../../core/network/paginated_history.dart';
import '../models/energy_consumption_model.dart';

class EnergyConsumptionService {
  EnergyConsumptionService(this._api);
  final ApiClient _api;

  Future<EnergyConsumptionPredictResponse> predict(Object request) async {
    final response = await _api.post('/api/energy/energy-consumption/predict', request);
    return EnergyConsumptionPredictResponse.fromJson(asJsonMap(response));
  }

  Future<PaginatedHistory<EnergyConsumptionHistoryDto>> getHistory({int page = 1, int pageSize = 20}) async {
    final response = await _api.get('/api/energy/energy-consumption/history?page=$page&pageSize=$pageSize');
    final data = asJsonMap(response);
    final items = (data['items'] as List).map((e) => EnergyConsumptionHistoryDto.fromJson(e)).toList();
    return PaginatedHistory<EnergyConsumptionHistoryDto>(
      items: items,
      totalCount: data['totalCount'] ?? 0,
      page: data['page'] ?? 1,
      pageSize: data['pageSize'] ?? 20,
    );
  }

}
