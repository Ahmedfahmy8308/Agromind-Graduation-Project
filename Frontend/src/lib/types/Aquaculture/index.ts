/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Aquaculture Module — AI Prediction Types ────────────────────────────────────

import type { PaginatedHistory } from '../pagination';

export interface FishDiseaseDetectionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  imageUrl: string | null;
  createdAt: string;
}

export type FishDiseaseDetectionHistoryPage = PaginatedHistory<FishDiseaseDetectionHistoryDto>;

export interface FishDiseaseDetectionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
  imageUrl: string | null;
}

export interface FishGrowthPredictionRequest {
  weight: number;
  length: number;
  temperature: number;
  do: number;
  ph: number;
  ammonia: number;
  nitrate: number;
  feedProvided: number;
}

export interface FishGrowthPredictionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type FishGrowthPredictionHistoryPage = PaginatedHistory<FishGrowthPredictionHistoryDto>;

export interface FishGrowthPredictionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface FishTypeDetectionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  imageUrl: string | null;
  createdAt: string;
}

export type FishTypeDetectionHistoryPage = PaginatedHistory<FishTypeDetectionHistoryDto>;

export interface FishTypeDetectionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
  imageUrl: string | null;
}

export interface ShrimpDiseaseDetectionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  imageUrl: string | null;
  createdAt: string;
}

export type ShrimpDiseaseDetectionHistoryPage = PaginatedHistory<ShrimpDiseaseDetectionHistoryDto>;

export interface ShrimpDiseaseDetectionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
  imageUrl: string | null;
}

export interface WaterQualityPredictionRequest {
  ph: number;
  temperature: number;
  turbidity: number;
  do: number;
  nh3: number;
  no2: number;
  no3: number;
}

export interface WaterQualityPredictionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type WaterQualityPredictionHistoryPage = PaginatedHistory<WaterQualityPredictionHistoryDto>;

export interface WaterQualityPredictionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface FishStockEliminationPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface FishStockEliminationHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type FishStockEliminationHistoryPage = PaginatedHistory<FishStockEliminationHistoryDto>;

export interface ShrimpStockEliminationPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface ShrimpStockEliminationHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type ShrimpStockEliminationHistoryPage = PaginatedHistory<ShrimpStockEliminationHistoryDto>;
