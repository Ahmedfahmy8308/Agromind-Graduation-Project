/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../domain/repositories/agriculture_repository_interface.dart';
import '../models/crop_disease_detection_model.dart';
import '../models/crop_recommendation_model.dart';
import '../models/crop_yield_prediction_model.dart';
import '../../../energy/data/models/energy_consumption_model.dart';
import '../services/crop_disease_detection_service.dart';
import '../services/crop_recommendation_service.dart';
import '../services/crop_yield_prediction_service.dart';
import '../../../energy/data/services/energy_consumption_service.dart';

class AgricultureRepository implements AgricultureRepositoryInterface {
  final CropDiseaseDetectionService _cropDisease;
  final CropRecommendationService _cropRecommendation;
  final CropYieldPredictionService _cropYield;
  final EnergyConsumptionService _energyConsumption;

  AgricultureRepository({
    required CropDiseaseDetectionService cropDisease,
    required CropRecommendationService cropRecommendation,
    required CropYieldPredictionService cropYield,
    required EnergyConsumptionService energyConsumption,
  })  : _cropDisease = cropDisease,
        _cropRecommendation = cropRecommendation,
        _cropYield = cropYield,
        _energyConsumption = energyConsumption;

  @override
  Future<CropDiseaseDetectionPredictResponse> predictCropDisease(String imagePath) {
    return _cropDisease.predict(imagePath);
  }

  @override
  Future<CropRecommendationPredictResponse> predictCropRecommendation(
    CropRecommendationRequest request,
  ) {
    return _cropRecommendation.predict(request);
  }

  @override
  Future<CropYieldPredictionPredictResponse> predictCropYield(
    CropYieldPredictionRequest request,
  ) {
    return _cropYield.predict(request);
  }

  @override
  Future<EnergyConsumptionPredictResponse> predictFarmEnergyConsumption(
    Object requestBody,
  ) {
    return _energyConsumption.predict(requestBody);
  }
}
