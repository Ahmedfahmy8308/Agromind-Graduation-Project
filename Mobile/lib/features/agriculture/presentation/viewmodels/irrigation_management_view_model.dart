/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../data/models/irrigation_management_model.dart';
import '../../data/services/irrigation_management_service.dart';

class IrrigationManagementViewModel extends ChangeNotifier {
  final IrrigationManagementService _service;

  IrrigationManagementViewModel(this._service);

  bool _loading = false;
  bool get loading => _loading;

  Map<String, dynamic>? _result;
  Map<String, dynamic>? get result => _result;

  Future<void> predict(Map<String, dynamic> requestData) async {
    _loading = true;
    _result = null;
    notifyListeners();

    try {
      final req = IrrigationManagementRequest(
        nitrogen: (requestData['nitrogen'] as num?)?.toDouble() ?? 0,
        phosphorus: (requestData['phosphorus'] as num?)?.toDouble() ?? 0,
        potassium: (requestData['potassium'] as num?)?.toDouble() ?? 0,
        temperature: (requestData['temperature'] as num?)?.toDouble() ?? 0,
        humidity: (requestData['humidity'] as num?)?.toDouble() ?? 0,
        ph: (requestData['ph'] as num?)?.toDouble() ?? 0,
        rainfall: (requestData['rainfall'] as num?)?.toDouble() ?? 0,
        crop: requestData['crop']?.toString() ?? 'rice',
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
