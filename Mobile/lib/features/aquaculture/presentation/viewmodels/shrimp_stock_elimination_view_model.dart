/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import '../../data/services/shrimp_stock_elimination_service.dart';
import '../../data/models/shrimp_stock_elimination_model.dart';

class ShrimpStockEliminationViewModel extends ChangeNotifier {
  final ShrimpStockEliminationService _service;

  ShrimpStockEliminationViewModel(this._service);

  bool _loading = false;
  bool get loading => _loading;

  ShrimpStockEliminationPredictResponse? _result;
  ShrimpStockEliminationPredictResponse? get result => _result;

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
