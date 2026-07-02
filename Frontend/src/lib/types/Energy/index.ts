/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Energy Module — AI Prediction Types ────────────────────────────────────

import type { PaginatedHistory } from '../pagination';

export interface EnergyConsumptionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type EnergyConsumptionHistoryPage = PaginatedHistory<EnergyConsumptionHistoryDto>;

export interface EnergyConsumptionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface SolarPowerForecastHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type SolarPowerForecastHistoryPage = PaginatedHistory<SolarPowerForecastHistoryDto>;

export interface SolarPowerForecastPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}
