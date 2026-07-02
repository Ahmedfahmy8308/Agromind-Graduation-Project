/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Agriculture API Client ─────────────────────────────────────────────────────

import apiClient from '../client';
import type {
  CropDiseaseDetectionHistoryPage,
  CropDiseaseDetectionPredictResponse,
  CropRecommendationHistoryPage,
  CropRecommendationPredictResponse,
  CropRecommendationRequest,
  CropYieldPredictionHistoryPage,
  CropYieldPredictionPredictResponse,
  CropYieldPredictionRequest,
  FertilizerOptimizationHistoryPage,
  FertilizerOptimizationPredictResponse,
  FertilizerOptimizationRequest,
  FruitRipenessPredictionHistoryPage,
  FruitRipenessPredictionPredictResponse,
  FruitTypePredictionHistoryPage,
  FruitTypePredictionPredictResponse,
  IrrigationManagementHistoryPage,
  IrrigationManagementPredictResponse,
  IrrigationManagementRequest,
} from '@/lib/types/Agriculture';

/**
 * CropDisease Detection — upload an image and get an AI prediction.
 */
export async function predictCropDiseaseDetection(
  image: File,
): Promise<CropDiseaseDetectionPredictResponse> {
  const form = new FormData();
  form.append('image', image);
  const { data } = await apiClient.post<CropDiseaseDetectionPredictResponse>(
    '/api/agriculture/crop-disease/predict',
    form,
  );
  return data;
}

/**
 * Fetch paginated prediction history for CropDiseaseDetection.
 */
export async function getCropDiseaseDetectionHistory(
  page = 1,
  pageSize = 20,
): Promise<CropDiseaseDetectionHistoryPage> {
  const { data } = await apiClient.get<CropDiseaseDetectionHistoryPage>(
    '/api/agriculture/crop-disease/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * CropRecommendation — send structured input and get an AI prediction.
 */
export async function predictCropRecommendation(
  request: CropRecommendationRequest,
): Promise<CropRecommendationPredictResponse> {
  const { data } = await apiClient.post<CropRecommendationPredictResponse>(
    '/api/agriculture/crop-recommendation/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for CropRecommendation.
 */
export async function getCropRecommendationHistory(
  page = 1,
  pageSize = 20,
): Promise<CropRecommendationHistoryPage> {
  const { data } = await apiClient.get<CropRecommendationHistoryPage>(
    '/api/agriculture/crop-recommendation/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * CropYieldPrediction — send structured input and get an AI prediction.
 */
export async function predictCropYieldPrediction(
  request: CropYieldPredictionRequest,
): Promise<CropYieldPredictionPredictResponse> {
  const { data } = await apiClient.post<CropYieldPredictionPredictResponse>(
    '/api/agriculture/crop-yield/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for CropYieldPrediction.
 */
export async function getCropYieldPredictionHistory(
  page = 1,
  pageSize = 20,
): Promise<CropYieldPredictionHistoryPage> {
  const { data } = await apiClient.get<CropYieldPredictionHistoryPage>(
    '/api/agriculture/crop-yield/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * FertilizerOptimization — send structured input and get an AI prediction.
 */
export async function predictFertilizerOptimization(
  request: FertilizerOptimizationRequest,
): Promise<FertilizerOptimizationPredictResponse> {
  const { data } = await apiClient.post<FertilizerOptimizationPredictResponse>(
    '/api/agriculture/fertilizer-optimization/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for FertilizerOptimization.
 */
export async function getFertilizerOptimizationHistory(
  page = 1,
  pageSize = 20,
): Promise<FertilizerOptimizationHistoryPage> {
  const { data } = await apiClient.get<FertilizerOptimizationHistoryPage>(
    '/api/agriculture/fertilizer-optimization/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * FruitRipeness — upload an image and get an AI prediction.
 */
export async function predictFruitRipenessPrediction(
  image: File,
): Promise<FruitRipenessPredictionPredictResponse> {
  const form = new FormData();
  form.append('image', image);
  const { data } = await apiClient.post<FruitRipenessPredictionPredictResponse>(
    '/api/agriculture/fruit-ripeness/predict',
    form,
  );
  return data;
}

/**
 * Fetch paginated prediction history for FruitRipenessPrediction.
 */
export async function getFruitRipenessPredictionHistory(
  page = 1,
  pageSize = 20,
): Promise<FruitRipenessPredictionHistoryPage> {
  const { data } = await apiClient.get<FruitRipenessPredictionHistoryPage>(
    '/api/agriculture/fruit-ripeness/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * FruitType — upload an image and get an AI prediction.
 */
export async function predictFruitTypePrediction(
  image: File,
): Promise<FruitTypePredictionPredictResponse> {
  const form = new FormData();
  form.append('image', image);
  const { data } = await apiClient.post<FruitTypePredictionPredictResponse>(
    '/api/agriculture/fruit-type/predict',
    form,
  );
  return data;
}

/**
 * Fetch paginated prediction history for FruitTypePrediction.
 */
export async function getFruitTypePredictionHistory(
  page = 1,
  pageSize = 20,
): Promise<FruitTypePredictionHistoryPage> {
  const { data } = await apiClient.get<FruitTypePredictionHistoryPage>(
    '/api/agriculture/fruit-type/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * IrrigationManagement — send structured input and get an AI prediction.
 */
export async function predictIrrigationManagement(
  request: IrrigationManagementRequest,
): Promise<IrrigationManagementPredictResponse> {
  const { data } = await apiClient.post<IrrigationManagementPredictResponse>(
    '/api/agriculture/irrigation-management/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for IrrigationManagement.
 */
export async function getIrrigationManagementHistory(
  page = 1,
  pageSize = 20,
): Promise<IrrigationManagementHistoryPage> {
  const { data } = await apiClient.get<IrrigationManagementHistoryPage>(
    '/api/agriculture/irrigation-management/history',
    { params: { page, pageSize } },
  );
  return data;
}
