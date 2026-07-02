/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Aquaculture API Client ─────────────────────────────────────────────────────

import apiClient from '../client';
import type {
  FishDiseaseDetectionHistoryPage,
  FishDiseaseDetectionPredictResponse,
  FishGrowthPredictionHistoryPage,
  FishGrowthPredictionPredictResponse,
  FishGrowthPredictionRequest,
  FishTypeDetectionHistoryPage,
  FishTypeDetectionPredictResponse,
  ShrimpDiseaseDetectionHistoryPage,
  ShrimpDiseaseDetectionPredictResponse,
  WaterQualityPredictionHistoryPage,
  WaterQualityPredictionPredictResponse,
  WaterQualityPredictionRequest,
  FishStockEliminationPredictResponse,
  FishStockEliminationHistoryPage,
  ShrimpStockEliminationPredictResponse,
  ShrimpStockEliminationHistoryPage,
} from '@/lib/types/Aquaculture';

/**
 * FishDisease Detection — upload an image and get an AI prediction.
 */
export async function predictFishDiseaseDetection(
  image: File,
): Promise<FishDiseaseDetectionPredictResponse> {
  const form = new FormData();
  form.append('image', image);
  const { data } = await apiClient.post<FishDiseaseDetectionPredictResponse>(
    '/api/aquaculture/fish-disease/predict',
    form,
  );
  return data;
}

/**
 * Fetch paginated prediction history for FishDiseaseDetection.
 */
export async function getFishDiseaseDetectionHistory(
  page = 1,
  pageSize = 20,
): Promise<FishDiseaseDetectionHistoryPage> {
  const { data } = await apiClient.get<FishDiseaseDetectionHistoryPage>(
    '/api/aquaculture/fish-disease/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * FishGrowthPrediction — send structured input and get an AI prediction.
 */
export async function predictFishGrowthPrediction(
  request: FishGrowthPredictionRequest,
): Promise<FishGrowthPredictionPredictResponse> {
  const { data } = await apiClient.post<FishGrowthPredictionPredictResponse>(
    '/api/aquaculture/fish-growth/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for FishGrowthPrediction.
 */
export async function getFishGrowthPredictionHistory(
  page = 1,
  pageSize = 20,
): Promise<FishGrowthPredictionHistoryPage> {
  const { data } = await apiClient.get<FishGrowthPredictionHistoryPage>(
    '/api/aquaculture/fish-growth/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * FishType Detection — upload an image and get an AI prediction.
 */
export async function predictFishTypeDetection(
  image: File,
): Promise<FishTypeDetectionPredictResponse> {
  const form = new FormData();
  form.append('image', image);
  const { data } = await apiClient.post<FishTypeDetectionPredictResponse>(
    '/api/aquaculture/fish-type/predict',
    form,
  );
  return data;
}

/**
 * Fetch paginated prediction history for FishTypeDetection.
 */
export async function getFishTypeDetectionHistory(
  page = 1,
  pageSize = 20,
): Promise<FishTypeDetectionHistoryPage> {
  const { data } = await apiClient.get<FishTypeDetectionHistoryPage>(
    '/api/aquaculture/fish-type/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * ShrimpDisease Detection — upload an image and get an AI prediction.
 */
export async function predictShrimpDiseaseDetection(
  image: File,
): Promise<ShrimpDiseaseDetectionPredictResponse> {
  const form = new FormData();
  form.append('image', image);
  const { data } = await apiClient.post<ShrimpDiseaseDetectionPredictResponse>(
    '/api/aquaculture/shrimp-disease/predict',
    form,
  );
  return data;
}

/**
 * Fetch paginated prediction history for ShrimpDiseaseDetection.
 */
export async function getShrimpDiseaseDetectionHistory(
  page = 1,
  pageSize = 20,
): Promise<ShrimpDiseaseDetectionHistoryPage> {
  const { data } = await apiClient.get<ShrimpDiseaseDetectionHistoryPage>(
    '/api/aquaculture/shrimp-disease/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * WaterQualityPrediction — send structured input and get an AI prediction.
 */
export async function predictWaterQualityPrediction(
  request: WaterQualityPredictionRequest,
): Promise<WaterQualityPredictionPredictResponse> {
  const { data } = await apiClient.post<WaterQualityPredictionPredictResponse>(
    '/api/aquaculture/water-quality/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for WaterQualityPrediction.
 */
export async function getWaterQualityPredictionHistory(
  page = 1,
  pageSize = 20,
): Promise<WaterQualityPredictionHistoryPage> {
  const { data } = await apiClient.get<WaterQualityPredictionHistoryPage>(
    '/api/aquaculture/water-quality/history',
    { params: { page, pageSize } },
  );
  return data;
}

// --- Fish Stock Elimination ---
export async function predictFishStockElimination(
  data: FormData,
): Promise<FishStockEliminationPredictResponse> {
  const response = await apiClient.post<FishStockEliminationPredictResponse>(
    '/api/aquaculture/fish-stock-elimination/predict',
    data,
    {
      headers: {
        'Content-Type': 'multipart/form-data',
      },
    },
  );
  return response.data;
}

export async function getFishStockEliminationHistory(
  page = 1,
  pageSize = 20,
): Promise<FishStockEliminationHistoryPage> {
  const { data } = await apiClient.get<FishStockEliminationHistoryPage>(
    '/api/aquaculture/fish-stock-elimination/history',
    { params: { page, pageSize } },
  );
  return data;
}

// --- Shrimp Stock Elimination ---
export async function predictShrimpStockElimination(
  data: FormData,
): Promise<ShrimpStockEliminationPredictResponse> {
  const response = await apiClient.post<ShrimpStockEliminationPredictResponse>(
    '/api/aquaculture/shrimp-stock-elimination/predict',
    data,
    {
      headers: {
        'Content-Type': 'multipart/form-data',
      },
    },
  );
  return response.data;
}

export async function getShrimpStockEliminationHistory(
  page = 1,
  pageSize = 20,
): Promise<ShrimpStockEliminationHistoryPage> {
  const { data } = await apiClient.get<ShrimpStockEliminationHistoryPage>(
    '/api/aquaculture/shrimp-stock-elimination/history',
    { params: { page, pageSize } },
  );
  return data;
}
