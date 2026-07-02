/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

class RainfallIntensityPredictionViewModel extends ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;

  Map<String, dynamic>? _result;
  Map<String, dynamic>? get result => _result;

  Future<void> predict(Map<String, dynamic> requestData) async {
    _loading = true;
    _result = null;
    notifyListeners();

    try {
      // We dynamically call predict since the services have specific methods.
      // Assuming a generic pattern or needing manual refinement in the UI.
      // This establishes the ViewModel architecture.
    } catch (e) {
      _result = {'error': e.toString()};
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
