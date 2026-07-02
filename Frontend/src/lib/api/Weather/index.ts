/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Weather API Client ─────────────────────────────────────────────────────

import apiClient from '../client';
import type {
  DroughtRiskPredictionHistoryPage,
  DroughtRiskPredictionPredictResponse,
  DroughtRiskPredictionRequest,
  FloodProbabilityPredictionHistoryPage,
  FloodProbabilityPredictionPredictResponse,
  FloodProbabilityPredictionRequest,
  RainfallIntensityPredictionHistoryPage,
  RainfallIntensityPredictionPredictResponse,
  RainfallIntensityPredictionRequest,
  ShortTermWeatherPredictionHistoryPage,
  ShortTermWeatherPredictionPredictResponse,
} from '@/lib/types/Weather';

/**
 * DroughtRiskPrediction — send structured input and get an AI prediction.
 */
export async function predictDroughtRiskPrediction(
  request: DroughtRiskPredictionRequest,
): Promise<DroughtRiskPredictionPredictResponse> {
  const { data } = await apiClient.post<DroughtRiskPredictionPredictResponse>(
    '/api/weather/drought-risk/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for DroughtRiskPrediction.
 */
export async function getDroughtRiskPredictionHistory(
  page = 1,
  pageSize = 20,
): Promise<DroughtRiskPredictionHistoryPage> {
  const { data } = await apiClient.get<DroughtRiskPredictionHistoryPage>(
    '/api/weather/drought-risk/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * FloodProbabilityPrediction — send structured input and get an AI prediction.
 */
export async function predictFloodProbabilityPrediction(
  request: FloodProbabilityPredictionRequest,
): Promise<FloodProbabilityPredictionPredictResponse> {
  const { data } = await apiClient.post<FloodProbabilityPredictionPredictResponse>(
    '/api/weather/flood-probability/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for FloodProbabilityPrediction.
 */
export async function getFloodProbabilityPredictionHistory(
  page = 1,
  pageSize = 20,
): Promise<FloodProbabilityPredictionHistoryPage> {
  const { data } = await apiClient.get<FloodProbabilityPredictionHistoryPage>(
    '/api/weather/flood-probability/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * RainfallIntensityPrediction — send structured input and get an AI prediction.
 */
export async function predictRainfallIntensityPrediction(
  request: RainfallIntensityPredictionRequest,
): Promise<RainfallIntensityPredictionPredictResponse> {
  const { data } = await apiClient.post<RainfallIntensityPredictionPredictResponse>(
    '/api/weather/rainfall-intensity/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for RainfallIntensityPrediction.
 */
export async function getRainfallIntensityPredictionHistory(
  page = 1,
  pageSize = 20,
): Promise<RainfallIntensityPredictionHistoryPage> {
  const { data } = await apiClient.get<RainfallIntensityPredictionHistoryPage>(
    '/api/weather/rainfall-intensity/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * ShortTermWeatherPrediction — send a complex JSON payload and get an AI prediction.
 */
export async function predictShortTermWeatherPrediction(
  request: Record<string, unknown>,
): Promise<ShortTermWeatherPredictionPredictResponse> {
  const { data } = await apiClient.post<ShortTermWeatherPredictionPredictResponse>(
    '/api/weather/short-term-weather/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for ShortTermWeatherPrediction.
 */
export async function getShortTermWeatherPredictionHistory(
  page = 1,
  pageSize = 20,
): Promise<ShortTermWeatherPredictionHistoryPage> {
  const { data } = await apiClient.get<ShortTermWeatherPredictionHistoryPage>(
    '/api/weather/short-term-weather/history',
    { params: { page, pageSize } },
  );
  return data;
}
