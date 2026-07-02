/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Agriculture Module — AI Prediction Types ────────────────────────────────────

import type { PaginatedHistory } from '../pagination';

export interface CropDiseaseDetectionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  imageUrl: string | null;
  createdAt: string;
}

export type CropDiseaseDetectionHistoryPage = PaginatedHistory<CropDiseaseDetectionHistoryDto>;

export interface CropDiseaseDetectionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
  imageUrl: string | null;
}

export interface CropRecommendationRequest {
  N: number;
  P: number;
  K: number;
  temperature: number;
  humidity: number;
  ph: number;
  rainfall: number;
}

export interface CropRecommendationHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type CropRecommendationHistoryPage = PaginatedHistory<CropRecommendationHistoryDto>;

export interface CropRecommendationPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface CropYieldPredictionRequest {
  stateName: string;
  cropName: string;
  season: string;
  temperature: number;
  humidity: number;
  soilMoisture: number;
  area: number;
}

export interface CropYieldPredictionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type CropYieldPredictionHistoryPage = PaginatedHistory<CropYieldPredictionHistoryDto>;

export interface CropYieldPredictionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface FertilizerOptimizationRequest {
  temperature: number;
  humidity: number;
  moisture: number;
  soilType: number;
  cropType: number;
  nitrogen: number;
  potassium: number;
  phosphorous: number;
  soilPh: number;
  organicCarbon: number;
  cropGrowthStage: number;
}

export interface FertilizerOptimizationHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type FertilizerOptimizationHistoryPage = PaginatedHistory<FertilizerOptimizationHistoryDto>;

export interface FertilizerOptimizationPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}

export interface FruitRipenessPredictionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  imageUrl: string | null;
  createdAt: string;
}

export type FruitRipenessPredictionHistoryPage =
  PaginatedHistory<FruitRipenessPredictionHistoryDto>;

export interface FruitRipenessPredictionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
  imageUrl: string | null;
}

export interface FruitTypePredictionHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  imageUrl: string | null;
  createdAt: string;
}

export type FruitTypePredictionHistoryPage = PaginatedHistory<FruitTypePredictionHistoryDto>;

export interface FruitTypePredictionPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
  imageUrl: string | null;
}

export interface IrrigationManagementRequest {
  nitrogen: number;
  phosphorus: number;
  potassium: number;
  temperature: number;
  humidity: number;
  ph: number;
  rainfall: number;
  crop: string;
}

export interface IrrigationManagementHistoryDto {
  id: number;
  aiResultJson: string;
  llmEnhancement: string | null;
  requestJson: string;
  createdAt: string;
}

export type IrrigationManagementHistoryPage = PaginatedHistory<IrrigationManagementHistoryDto>;

export interface IrrigationManagementPredictResponse {
  result: unknown;
  llmEnhancement: string | null;
}
