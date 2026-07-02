/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../dependency_injection.dart';
import '../../data/services/crop_service.dart';
import '../constants/crop_yield_form_constants.dart';

final cropYieldViewModelProvider =
    ChangeNotifierProvider.autoDispose<CropYieldViewModel>((ref) {
      final cropService = CropService(ref.watch(cropYieldPredictionServiceProvider));
      return CropYieldViewModel(cropService);
    });

class CropYieldViewModel extends ChangeNotifier {
  CropYieldViewModel(this._cropService) {
    _selectedRegion = cropYieldRegions.first;
    _selectedCrop = cropYieldCrops.first;

    yearController.addListener(_notifySafely);
    rainfallController.addListener(_notifySafely);
    pesticideController.addListener(_notifySafely);
    tempController.addListener(_notifySafely);
  }

  final CropService _cropService;

  final formKey = GlobalKey<FormState>();
  final yearController = TextEditingController();
  final rainfallController = TextEditingController();
  final pesticideController = TextEditingController();
  final tempController = TextEditingController();

  String? _selectedRegion;
  String? _selectedCrop;
  bool _isLoading = false;
  CropPredictionResult? _result;

  String? get selectedRegion => _selectedRegion;
  String? get selectedCrop => _selectedCrop;
  bool get isLoading => _isLoading;
  CropPredictionResult? get result => _result;

  bool get isFormValid {
    return yearController.text.trim().isNotEmpty &&
        rainfallController.text.trim().isNotEmpty &&
        pesticideController.text.trim().isNotEmpty &&
        tempController.text.trim().isNotEmpty &&
        _selectedRegion != null &&
        _selectedCrop != null;
  }

  void setRegion(String? value) {
    _selectedRegion = value;
    notifyListeners();
  }

  void setCrop(String? value) {
    _selectedCrop = value;
    notifyListeners();
  }

  Future<bool> predictYield() async {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid || _selectedRegion == null || _selectedCrop == null) {
      return false;
    }

    _isLoading = true;
    notifyListeners();

    try {
      final input = CropPredictionInput(
        region: _selectedRegion!,
        crop: _selectedCrop!,
        year: int.parse(yearController.text.trim()),
        rainfall: double.parse(rainfallController.text.trim()),
        pesticide: double.parse(pesticideController.text.trim()),
        temperature: double.parse(tempController.text.trim()),
      );

      _result = await _cropService.predictYield(input);
      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  String? validateYear(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Year is required';

    final parsed = int.tryParse(text);
    if (parsed == null) return 'Year must be numeric';
    if (parsed < 2007 || parsed > 2015) {
      return 'Year must be between 2007 and 2015';
    }

    return null;
  }

  String? validateRainfall(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Rainfall is required';

    final parsed = double.tryParse(text);
    if (parsed == null) return 'Rainfall must be a valid number';
    if (parsed < 0 || parsed > 400000) {
      return 'Rainfall must be between 0 and 400,000 mm';
    }

    return null;
  }

  String? validatePesticide(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Pesticide is required';

    final parsed = double.tryParse(text);
    if (parsed == null) return 'Pesticide must be a valid number';
    if (parsed < 0.5 || parsed > 1.2) {
      return 'Pesticide must be between 0.5 and 1.2 t/ha';
    }

    return null;
  }

  String? validateTemperature(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Temperature is required';

    final parsed = double.tryParse(text);
    if (parsed == null) return 'Temperature must be a valid number';
    if (parsed < 0 || parsed > 40) {
      return 'Temperature must be between 0 and 40 °C';
    }

    return null;
  }

  void _notifySafely() {
    notifyListeners();
  }

  @override
  void dispose() {
    yearController.removeListener(_notifySafely);
    rainfallController.removeListener(_notifySafely);
    pesticideController.removeListener(_notifySafely);
    tempController.removeListener(_notifySafely);
    yearController.dispose();
    rainfallController.dispose();
    pesticideController.dispose();
    tempController.dispose();
    super.dispose();
  }
}
