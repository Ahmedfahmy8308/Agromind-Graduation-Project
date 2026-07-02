/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../data/models/fertilizer_optimization_model.dart';
import '../../data/services/fertilizer_optimization_service.dart';

class FertilizerOptimizationViewModel extends ChangeNotifier {
  final FertilizerOptimizationService _service;

  FertilizerOptimizationViewModel(this._service);

  bool _loading = false;
  bool get loading => _loading;

  Map<String, dynamic>? _result;
  Map<String, dynamic>? get result => _result;

  Future<void> predict(Map<String, dynamic> requestData) async {
    _loading = true;
    _result = null;
    notifyListeners();

    try {
      final req = FertilizerOptimizationRequest(
        temperature: (requestData['temperature'] as num?)?.toDouble() ?? 25,
        humidity: (requestData['humidity'] as num?)?.toDouble() ?? 55,
        moisture: (requestData['moisture'] as num?)?.toDouble() ?? 0,
        soilType: (requestData['soilType'] as num?)?.toDouble() ?? 0,
        cropType: (requestData['cropType'] as num?)?.toDouble() ?? 0,
        nitrogen: (requestData['nitrogen'] as num?)?.toDouble() ?? 0,
        potassium: (requestData['potassium'] as num?)?.toDouble() ?? 0,
        phosphorous: (requestData['phosphorous'] as num?)?.toDouble() ?? 0,
        soilPh: (requestData['soilPh'] as num?)?.toDouble() ?? 6.5,
        organicCarbon: (requestData['organicCarbon'] as num?)?.toDouble() ?? 1.2,
        cropGrowthStage: (requestData['cropGrowthStage'] as num?)?.toDouble() ?? 0,
      );
      final res = await _service.predict(req);
      _result = {
        'result': res.result,
        'llmEnhancement': res.llmEnhancement,
      };
    } catch (e) {
      _result = {'error': e.toString()};
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
