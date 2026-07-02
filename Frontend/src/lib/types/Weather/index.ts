/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Weather Module — AI Prediction Types ────────────────────────────────────

import type { PaginatedHistory } from '../pagination';

export interface DroughtRiskPredictionRequest {
  rh2m: number;
  t2mMax: number;
  t2mMin: number;
  t2m: number;
  ws2m: number;
  allskySfcSwDwn: number;
  prectotcorr: number;
  spei: number;
  latitude: number;
  longitude: number;
  month: number;
}

export interface DroughtRiskPredictionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type DroughtRiskPredictionHistoryPage = PaginatedHistory<DroughtRiskPredictionHistoryDto>;

export interface DroughtRiskPredictionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface FloodProbabilityPredictionRequest {
  monsoonIntensity: number;
  topographyDrainage: number;
  riverManagement: number;
  deforestation: number;
  urbanization: number;
  climateChange: number;
  damsQuality: number;
  siltation: number;
  agriculturalPractices: number;
  encroachments: number;
  ineffectiveDisasterPreparedness: number;
  drainageSystems: number;
  coastalVulnerability: number;
  landslides: number;
  watersheds: number;
  deterioratingInfrastructure: number;
  populationScore: number;
  wetlandLoss: number;
  inadequatePlanning: number;
  politicalFactors: number;
  aspectRatio: number;
}

export interface FloodProbabilityPredictionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type FloodProbabilityPredictionHistoryPage =
  PaginatedHistory<FloodProbabilityPredictionHistoryDto>;

export interface FloodProbabilityPredictionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface RainfallIntensityPredictionRequest {
  year: number;
  month: number;
  day: number;
  temperature: number;
  relativeHumidity: number;
  specificHumidity: number;
}

export interface RainfallIntensityPredictionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type RainfallIntensityPredictionHistoryPage =
  PaginatedHistory<RainfallIntensityPredictionHistoryDto>;

export interface RainfallIntensityPredictionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface ShortTermWeatherPredictionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type ShortTermWeatherPredictionHistoryPage =
  PaginatedHistory<ShortTermWeatherPredictionHistoryDto>;

export interface ShortTermWeatherPredictionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}
