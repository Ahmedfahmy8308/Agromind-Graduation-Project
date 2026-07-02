/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../data/models/crop_disease_detection_model.dart';
import '../../data/models/crop_recommendation_model.dart';
import '../../data/models/crop_yield_prediction_model.dart';
import '../../../energy/data/models/energy_consumption_model.dart';

/// Facade over Core agriculture + related energy prediction endpoints.
/// Prefer feature [Service] classes directly in new code; this exists for legacy call sites.
abstract class AgricultureRepositoryInterface {
  Future<CropDiseaseDetectionPredictResponse> predictCropDisease(String imagePath);

  Future<CropRecommendationPredictResponse> predictCropRecommendation(
    CropRecommendationRequest request,
  );

  Future<CropYieldPredictionPredictResponse> predictCropYield(
    CropYieldPredictionRequest request,
  );

  /// Farm energy consumption — request body is forwarded as JSON to Core (`object` binding).
  Future<EnergyConsumptionPredictResponse> predictFarmEnergyConsumption(
    Object requestBody,
  );
}
