/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Energy API Client ─────────────────────────────────────────────────────

import apiClient from '../client';
import type {
  EnergyConsumptionHistoryPage,
  EnergyConsumptionPredictResponse,
  SolarPowerForecastHistoryPage,
  SolarPowerForecastPredictResponse,
} from '@/lib/types/Energy';

/**
 * EnergyConsumption — send a complex JSON payload and get an AI prediction.
 */
export async function predictEnergyConsumption(
  request: Record<string, unknown>,
): Promise<EnergyConsumptionPredictResponse> {
  const { data } = await apiClient.post<EnergyConsumptionPredictResponse>(
    '/api/energy/energy-consumption/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for EnergyConsumption.
 */
export async function getEnergyConsumptionHistory(
  page = 1,
  pageSize = 20,
): Promise<EnergyConsumptionHistoryPage> {
  const { data } = await apiClient.get<EnergyConsumptionHistoryPage>(
    '/api/energy/energy-consumption/history',
    { params: { page, pageSize } },
  );
  return data;
}

/**
 * SolarPowerForecast — send a complex JSON payload and get an AI prediction.
 */
export async function predictSolarPowerForecast(
  request: Record<string, unknown>,
): Promise<SolarPowerForecastPredictResponse> {
  const { data } = await apiClient.post<SolarPowerForecastPredictResponse>(
    '/api/energy/solar-power/predict',
    request,
  );
  return data;
}

/**
 * Fetch paginated prediction history for SolarPowerForecast.
 */
export async function getSolarPowerForecastHistory(
  page = 1,
  pageSize = 20,
): Promise<SolarPowerForecastHistoryPage> {
  const { data } = await apiClient.get<SolarPowerForecastHistoryPage>(
    '/api/energy/solar-power/history',
    { params: { page, pageSize } },
  );
  return data;
}
