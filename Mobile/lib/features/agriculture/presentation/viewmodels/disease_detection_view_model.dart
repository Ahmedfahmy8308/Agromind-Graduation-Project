/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/services/crop_disease_detection_service.dart';

class DiseaseDetectionViewModel extends ChangeNotifier {
  final CropDiseaseDetectionService _diseaseService;
  DiseaseDetectionViewModel(this._diseaseService);
  final ImagePicker _picker = ImagePicker();

  XFile? _pickedImage;
  XFile? get pickedImage => _pickedImage;

  bool _loading = false;
  bool get loading => _loading;

  Map<String, dynamic>? _result;
  Map<String, dynamic>? get result => _result;

  Future<void> pickImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (picked != null) {
      _pickedImage = picked;
      _result = null;
      notifyListeners();
    }
  }

  void removeImage() {
    _pickedImage = null;
    _result = null;
    notifyListeners();
  }

  Future<bool> analyzePlant() async {
    if (_pickedImage == null) return false;

    _loading = true;
    _result = null;
    notifyListeners();

    try {
      final response = await _diseaseService.predict(_pickedImage!.path);
      _result = {
        'result': response.result,
        'llmEnhancement': response.llmEnhancement,
        'imageUrl': response.imageUrl,
      };
      return true;
    } catch (e) {
      _result = {'error': e.toString()};
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
