/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import '../../data/services/short_term_weather_prediction_service.dart';
import '../../data/models/short_term_weather_prediction_model.dart';

class ShortTermWeatherPredictionViewModel extends ChangeNotifier {
  final ShortTermWeatherPredictionService _service;

  ShortTermWeatherPredictionViewModel(this._service);

  bool _loading = false;
  bool get loading => _loading;

  ShortTermWeatherPredictionPredictResponse? _result;
  ShortTermWeatherPredictionPredictResponse? get result => _result;

  String? _error;
  String? get error => _error;

  Future<void> predict(Map<String, dynamic> requestData) async {
    _loading = true;
    _result = null;
    _error = null;
    notifyListeners();

    try {
      _result = await _service.predict(requestData);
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
