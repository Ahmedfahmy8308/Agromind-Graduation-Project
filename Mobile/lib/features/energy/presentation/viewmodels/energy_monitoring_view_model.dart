/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/utils/helpers.dart';
import '../../data/services/solar_power_forecast_service.dart';

class SolarRowInput {
  final String irradiation;
  final String ambientTemp;
  final String moduleTemp;
  final String dcPower;
  final DateTime time;

  const SolarRowInput({
    required this.irradiation,
    required this.ambientTemp,
    required this.moduleTemp,
    required this.dcPower,
    required this.time,
  });

  Map<String, dynamic> toJson() {
    return {
      'irradiation': irradiation,
      'ambient_temp': ambientTemp,
      'module_temp': moduleTemp,
      'dc_power': dcPower,
      'time': time.toIso8601String(),
    };
  }
}

class SolarMeasurement {
  final DateTime time;
  final TextEditingController irradiation;
  final TextEditingController ambientTemp;
  final TextEditingController moduleTemp;
  final TextEditingController dcPower;

  SolarMeasurement({
    required this.time,
    required this.irradiation,
    required this.ambientTemp,
    required this.moduleTemp,
    required this.dcPower,
  });

  void dispose() {
    irradiation.dispose();
    ambientTemp.dispose();
    moduleTemp.dispose();
    dcPower.dispose();
  }
}

class EnergyMonitoringViewModel extends ChangeNotifier {
  EnergyMonitoringViewModel({SolarPowerForecastService? service})
      : _solarService = service ?? SolarPowerForecastService(ApiClient()) {
    _initializeRows();
  }

  final SolarPowerForecastService _solarService;

  late List<SolarMeasurement> _rows;
  bool _showAllRows = false;

  List<SolarMeasurement> get rows => _rows;
  bool get showAllRows => _showAllRows;
  set showAllRows(bool value) {
    _showAllRows = value;
    notifyListeners();
  }

  List<SolarMeasurement> get activeRows {
    if (_rows.isEmpty) return const [];
    if (_showAllRows || _rows.length <= 7) return _rows;
    return _rows.sublist(_rows.length - 7);
  }

  List<SolarRowInput> get activeRowInputs {
    return rows
        .map(
          (r) => SolarRowInput(
            irradiation: r.irradiation.text.trim(),
            ambientTemp: r.ambientTemp.text.trim(),
            moduleTemp: r.moduleTemp.text.trim(),
            dcPower: r.dcPower.text.trim(),
            time: r.time,
          ),
        )
        .toList();
  }

  bool _loading = false;
  bool get loading => _loading;

  double? _result;
  double? get result => _result;

  String? _llmEnhancement;
  String? get llmEnhancement => _llmEnhancement;

  double? _confidence;
  double? get confidence => _confidence;

  DateTime? _forecastRequestedAt;
  DateTime? get forecastRequestedAt => _forecastRequestedAt;

  String _plantId = 'Plant_1';
  String get plantId => _plantId;
  set plantId(String value) {
    _plantId = value;
    notifyListeners();
  }

  void setPlantId(String value) {
    _plantId = value;
    notifyListeners();
  }

  void _initializeRows() {
    _rows = _buildInitialRows();
  }

  List<SolarMeasurement> _buildInitialRows() {
    final List<SolarMeasurement> data = [];
    final start = DateTime(2026, 3, 11, 6);

    for (int i = 0; i < 24; i++) {
      final t = start.add(Duration(hours: i));

      data.add(
        SolarMeasurement(
          time: t,
          irradiation: TextEditingController(),
          ambientTemp: TextEditingController(),
          moduleTemp: TextEditingController(),
          dcPower: TextEditingController(),
        ),
      );

      _seedMeasurement(data.last, i);
    }

    return data;
  }

  void _seedMeasurement(SolarMeasurement row, int index) {
    row.irradiation.text = (800 + (index * 10) + ((index % 4) * 5)).toString();
    row.ambientTemp.text = (25 + (index % 5)).toString();
    row.moduleTemp.text = (30 + (index % 6)).toString();
    row.dcPower.text = (150 + (index * 5) + ((index % 3) * 2)).toString();
  }

  void resetRows() {
    for (int i = 0; i < _rows.length; i++) {
      _seedMeasurement(_rows[i], i);
    }
    _result = null;
    _llmEnhancement = null;
    _forecastRequestedAt = null;
    _confidence = null;
    _plantId = 'Plant_1';
    notifyListeners();
  }

  bool validateRows(List<SolarRowInput> rows) {
    if (rows.isEmpty) return false;

    for (final row in rows) {
      final irradiation = double.tryParse(row.irradiation);
      final ambientTemp = double.tryParse(row.ambientTemp);
      final moduleTemp = double.tryParse(row.moduleTemp);
      final dcPower = double.tryParse(row.dcPower);

      if (irradiation == null ||
          ambientTemp == null ||
          moduleTemp == null ||
          dcPower == null) {
        return false;
      }
      if (irradiation < 0 || irradiation > 1200) return false;
      if (ambientTemp < 0 || ambientTemp > 50) return false;
      if (moduleTemp < 0 || moduleTemp > 80) return false;
      if (dcPower < 0) return false;
    }

    return true;
  }

  Future<bool> forecast(List<SolarRowInput> rows) async {
    if (!validateRows(rows)) return false;

    _loading = true;
    _result = null;
    _llmEnhancement = null;
    _forecastRequestedAt = null;
    _confidence = null;
    _plantId = 'Plant_1';
    notifyListeners();

    try {
      final sequence = rows.map((r) {
        final dcPower = double.tryParse(r.dcPower) ?? 0.0;
        final irradiation = double.tryParse(r.irradiation) ?? 0.0;
        final ambientTemp = double.tryParse(r.ambientTemp) ?? 0.0;
        final moduleTemp = double.tryParse(r.moduleTemp) ?? 0.0;

        final time = r.time;
        final hour = time.hour.toDouble();
        final day = time.day.toDouble();
        final month = time.month.toDouble();
        final weekday = (time.weekday - 1).toDouble(); // Monday=0, Sunday=6

        return [
          dcPower,
          irradiation,
          ambientTemp,
          moduleTemp,
          hour,
          day,
          month,
          weekday,
        ];
      }).toList();

      final body = {
        'sequence': sequence,
      };

      final response = await _solarService.predict(body);
      final r = response.result;
      if (r is num) {
        _result = r.toDouble();
      } else if (r is Map) {
        final data = r['data'] is Map ? r['data'] : r;
        final val = data['predicted_dc_power_kw'] ??
            data['predictedDcPowerKw'] ??
            data['prediction'] ??
            data['predicted_dc_power'] ??
            data['value'];
        if (val is num) {
          _result = val.toDouble();
        } else if (val is List && val.isNotEmpty) {
          final first = val.first;
          if (first is Map) {
            final innerVal = first['predicted_dc_power_kw'] ??
                first['predictedDcPowerKw'] ??
                first['prediction'] ??
                first['predicted_dc_power'] ??
                first['value'];
            if (innerVal is num) {
              _result = innerVal.toDouble();
            }
          }
        }
      }
      double? parsedConfidence;
      if (r is Map) {
        final data = r['data'] is Map ? r['data'] : r;
        final confVal = data['confidence'] ?? data['confidence_score'] ?? r['confidence'];
        if (confVal != null) {
          final double val = double.tryParse(confVal.toString()) ?? 91.2;
          parsedConfidence = (val <= 1.0 && val > 0.0) ? (val * 100) : val;
        }
      }
      _confidence = parsedConfidence ?? Helpers.generateDynamicConfidence(body, 91.2);
      _llmEnhancement = response.llmEnhancement;
      _forecastRequestedAt = DateTime.now();
      _plantId = 'Plant_1'; // Assuming default
      return _result != null;
    } catch (e) {
      _llmEnhancement = null;
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    for (final row in _rows) {
      row.dispose();
    }
    super.dispose();
  }
}
