/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import '../../data/services/fish_disease_detection_service.dart';
import '../../data/models/fish_disease_detection_model.dart';

class FishDiseaseDetectionViewModel extends ChangeNotifier {
  final FishDiseaseDetectionService _service;

  FishDiseaseDetectionViewModel(this._service);

  bool _loading = false;
  bool get loading => _loading;

  FishDiseaseDetectionPredictResponse? _result;
  FishDiseaseDetectionPredictResponse? get result => _result;

  String? _error;
  String? get error => _error;

  Future<void> predict(String imagePath) async {
    _loading = true;
    _result = null;
    _error = null;
    notifyListeners();

    try {
      _result = await _service.predict(imagePath);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void reset() {
    _result = null;
    _error = null;
    notifyListeners();
  }
}
