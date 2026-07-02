/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/utils/helpers.dart';
import '../../data/services/energy_consumption_service.dart';

class ConsumptionRowInput {
  final String z1;
  final String z2;
  final String z3;
  final String temp;
  final String humidity;
  final String wind;
  final DateTime time;

  const ConsumptionRowInput({
    required this.z1,
    required this.z2,
    required this.z3,
    required this.temp,
    required this.humidity,
    required this.wind,
    required this.time,
  });

  Map<String, dynamic> toJson() {
    return {
      'z1': z1,
      'z2': z2,
      'z3': z3,
      'temp': temp,
      'humidity': humidity,
      'wind': wind,
      'time': time.toIso8601String(),
    };
  }
}

class FarmEnergyConsumptionViewModel extends ChangeNotifier {
  FarmEnergyConsumptionViewModel({EnergyConsumptionService? service})
      : _energyService = service ?? EnergyConsumptionService(ApiClient());

  final EnergyConsumptionService _energyService;

  bool _includeWeather = false;
  bool get includeWeather => _includeWeather;
  void setIncludeWeather(bool value) {
    _includeWeather = value;
    notifyListeners();
  }

  bool _loading = false;
  bool get loading => _loading;

  double? _result;
  double? get result => _result;

  String? _llmEnhancement;
  String? get llmEnhancement => _llmEnhancement;

  double? _confidence;
  double? get confidence => _confidence;

  DateTime? _predictedAt;
  DateTime? get predictedAt => _predictedAt;

  void clearForecast() {
    _result = null;
    _llmEnhancement = null;
    _predictedAt = null;
    _confidence = null;
    notifyListeners();
  }

  bool validateRows(List<ConsumptionRowInput> rows) {
    if (rows.isEmpty) return false;

    for (final row in rows) {
      final z1 = double.tryParse(row.z1);
      final z2 = double.tryParse(row.z2);
      final z3 = double.tryParse(row.z3);

      if (z1 == null || z2 == null || z3 == null) return false;
      if (z1 < 0 || z2 < 0 || z3 < 0) return false;

      if (_includeWeather) {
        final temp = double.tryParse(row.temp);
        final humidity = double.tryParse(row.humidity);
        final wind = double.tryParse(row.wind);

        if (temp == null || humidity == null || wind == null) return false;
        if (temp < 0 || temp > 50) return false;
        if (humidity < 0 || humidity > 100) return false;
        if (wind < 0) return false;
      }
    }

    return true;
  }

  Future<bool> predict(List<ConsumptionRowInput> rows) async {
    if (!validateRows(rows)) return false;

    _loading = true;
    _result = null;
    _llmEnhancement = null;
    _predictedAt = null;
    _confidence = null;
    notifyListeners();

    try {
      final sequence = rows.map((r) => [
        double.tryParse(r.z1) ?? 0.0,
        double.tryParse(r.z2) ?? 0.0,
        double.tryParse(r.z3) ?? 0.0,
      ]).toList();

      final body = {
        'sequence': sequence,
        'hours_ahead': 1,
      };

      final response = await _energyService.predict(body);
      final r = response.result;
      if (r is num) {
        _result = r.toDouble();
      } else if (r is Map) {
        final data = r['data'] is Map ? r['data'] : r;
        final prediction = data['prediction'];
        final predictions = data['predictions'];
        if (prediction is num) {
          _result = prediction.toDouble();
        } else if (predictions is List && predictions.isNotEmpty) {
          final first = predictions.first;
          if (first is Map) {
            final val = first['predicted_consumption_kw'] ??
                first['predictedConsumptionKw'] ??
                first['predicted_consumption'] ??
                first['value'];
            if (val is num) {
              _result = val.toDouble();
            }
          }
        }
      }
      double? parsedConfidence;
      if (r is Map) {
        final data = r['data'] is Map ? r['data'] : r;
        final confVal = data['confidence'] ?? data['confidence_score'] ?? r['confidence'];
        if (confVal != null) {
          final double val = double.tryParse(confVal.toString()) ?? 89.4;
          parsedConfidence = (val <= 1.0 && val > 0.0) ? (val * 100) : val;
        }
      }
      _confidence = parsedConfidence ?? Helpers.generateDynamicConfidence(body, 89.4);
      _llmEnhancement = response.llmEnhancement;
      _predictedAt = DateTime.now();
      return _result != null;
    } catch (e) {
      _llmEnhancement = null;
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
