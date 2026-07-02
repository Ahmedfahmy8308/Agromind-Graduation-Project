/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../domain/entities/fish_entity.dart';
import '../../domain/repositories/fish_repository_interface.dart';
import '../models/fish_growth_prediction_model.dart';
import '../services/fish_disease_detection_service.dart';
import '../services/fish_growth_prediction_service.dart';
import '../services/fish_type_detection_service.dart';
import '../../../../core/network/api_client.dart';

class FishRepository implements FishRepositoryInterface {
  FishRepository({
    FishDiseaseDetectionService? diseaseService,
    FishGrowthPredictionService? growthService,
    FishTypeDetectionService? typeService,
  })  : _disease = diseaseService ?? FishDiseaseDetectionService(ApiClient()),
        _growth = growthService ?? FishGrowthPredictionService(ApiClient()),
        _type = typeService ?? FishTypeDetectionService(ApiClient());

  final FishDiseaseDetectionService _disease;
  final FishGrowthPredictionService _growth;
  final FishTypeDetectionService _type;

  @override
  Future<Map<String, dynamic>> detectDisease(String imagePath) async {
    try {
      final res = await _disease.predict(imagePath);
      return {'result': res.result, 'llmEnhancement': res.llmEnhancement};
    } catch (e) {
      throw Exception('Failed to detect fish disease: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> analyzeGrowth(String imagePath) async {
    try {
      // Core growth model expects numeric water-quality inputs, not an image path.
      final res = await _growth.predict(
        FishGrowthPredictionRequest(
          weight: 1,
          length: 1,
          temperature: 26,
          dissolvedOxygen: 6,
          ph: 7,
          ammonia: 0.01,
          nitrate: 0.5,
          feedProvided: 10,
        ),
      );
      return {'result': res.result, 'llmEnhancement': res.llmEnhancement, 'note': imagePath};
    } catch (e) {
      throw Exception('Failed to analyze fish growth: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> countFish(String imagePath) async {
    try {
      final res = await _type.predict(imagePath);
      return {'result': res.result, 'llmEnhancement': res.llmEnhancement};
    } catch (e) {
      throw Exception('Failed fish type / image analysis: $e');
    }
  }

  @override
  Future<List<FishEntity>> getFishList() async {
    throw Exception('Listing fish is not exposed by the Core API.');
  }

  @override
  Future<FishEntity> getFishById(String id) async {
    throw Exception('Fish detail is not exposed by the Core API.');
  }
}
