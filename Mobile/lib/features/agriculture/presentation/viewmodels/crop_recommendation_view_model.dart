/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../../../core/utils/helpers.dart';
import '../../data/models/crop_recommendation_model.dart';
import '../../data/services/crop_recommendation_service.dart';

class CropRecommendationViewModel extends ChangeNotifier {
  CropRecommendationViewModel(this._service) {
    // Keep UI in sync when text fields change (updates the ParamChip values)
    rainfallController.addListener(() => notifyListeners());
    tempController.addListener(() => notifyListeners());
  }

  final CropRecommendationService _service;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  double _soilPh = 7.0;
  double get soilPh => _soilPh;
  void setSoilPh(double value) {
    _soilPh = value;
    notifyListeners();
  }

  double _humidity = 50.0;
  double get humidity => _humidity;
  void setHumidity(double value) {
    _humidity = value;
    notifyListeners();
  }

  final TextEditingController rainfallController = TextEditingController();
  final TextEditingController tempController = TextEditingController();

  bool _loading = false;
  bool get loading => _loading;

  Map<String, String>? _result;
  Map<String, String>? get result => _result;

  // Do not call form validation during build — only check presence of values.
  // Actual form validation will run when the user presses the Recommend button.
  bool get isFormValid =>
      rainfallController.text.trim().isNotEmpty &&
      tempController.text.trim().isNotEmpty;

  String? validateRainfall(String? value) {
    if (value == null || value.isEmpty) {
      return 'Rainfall is required';
    }
    final num = double.tryParse(value);
    if (num == null) {
      return 'Enter a valid number';
    }
    if (num < 10 || num > 6000) {
      return 'Range: 10 – 6000 mm';
    }
    return null;
  }

  String? validateTemperature(String? value) {
    if (value == null || value.isEmpty) {
      return 'Temperature is required';
    }
    final num = double.tryParse(value);
    if (num == null) {
      return 'Enter a valid number';
    }
    if (num < 6.2 || num > 50) {
      return 'Range: 6.2 – 50 °C';
    }
    return null;
  }

  Future<bool> recommendCrop() async {
    // Run form validators only when the user explicitly requests a recommendation.
    if (!(formKey.currentState?.validate() ?? false)) return false;

    _loading = true;
    _result = null;
    notifyListeners();

    try {
      final request = CropRecommendationRequest(
        N: 90,
        P: 42,
        K: 43,
        temperature: double.parse(tempController.text),
        humidity: humidity,
        ph: _soilPh,
        rainfall: double.parse(rainfallController.text),
      );

      final prediction = await _service.predict(request);
      final cropName = _extractCropName(prediction.result);
      final confidence = _extractConfidence(prediction);
      _result = {
        'crop': cropName,
        'confidence': confidence,
        'ph': _soilPh.toStringAsFixed(1),
        'rainfall': rainfallController.text,
        'temp': tempController.text,
        'humidity': humidity.toStringAsFixed(0),
      };
      if (prediction.llmEnhancement != null &&
          prediction.llmEnhancement!.isNotEmpty) {
        _result!['llmEnhancement'] = prediction.llmEnhancement!;
      }
      return true;
    } catch (e) {
      _result = {'error': e.toString()};
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  String _extractConfidence(CropRecommendationPredictResponse prediction) {
    // Try from the parsed confidence field first
    if (prediction.confidence != null) {
      final double val = prediction.confidence!;
      final double scaled = (val <= 1.0 && val > 0.0) ? (val * 100) : val;
      return Helpers.formatDouble(scaled, fractionDigits: 1);
    }
    // Fallback: try extracting from the result map
    final r = prediction.result;
    if (r is Map) {
      final data = r['data'] is Map ? r['data'] as Map : r;
      final conf = data['confidence'];
      if (conf != null) {
        final d = double.tryParse(conf.toString());
        if (d != null) {
          final double scaled = (d <= 1.0 && d > 0.0) ? (d * 100) : d;
          return Helpers.formatDouble(scaled, fractionDigits: 1);
        }
      }
    }
    return '0';
  }

  String _extractCropName(dynamic result) {
    if (result == null) return '—';

    if (result is Map) {
      final data = result['data'] is Map ? result['data'] as Map : result;
      final rawCrop =
          data['crop'] ??
          data['recommended_crop'] ??
          data['recommendedCrop'] ??
          data['prediction'] ??
          data['label'] ??
          data['result'];
      if (rawCrop != null) {
        return rawCrop.toString().replaceAll(RegExp(r'[{}]'), '').trim();
      }
    }

    return result.toString().replaceAll(RegExp(r'[{}]'), '').trim();
  }

  @override
  void dispose() {
    rainfallController.dispose();
    tempController.dispose();
    super.dispose();
  }
}
