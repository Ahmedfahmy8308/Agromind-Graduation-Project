/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { DetailedStat, ModelType } from '@/lib/types';

// ── Platform Statistics ───────────────────────────────────────────────────────

export const PLATFORM_STATS: DetailedStat[] = [
  { value: 20, suffix: '', label: 'Total AI Models', sub: 'Trained & production-ready' },
  { value: 5, suffix: '', label: 'Modules Covered', sub: 'End-to-end agriculture stack' },
  { value: 4, suffix: '', label: 'Intelligence Layers', sub: 'ML, CV, Forecast, LLM' },
  { value: 500, suffix: '+', label: 'Active Farms', sub: 'Across 12 countries' },
];

// ── Model Architecture Breakdown ──────────────────────────────────────────────

export const MODEL_TYPES: ModelType[] = [
  { label: 'CNN (Computer Vision)', value: 8, color: '#6EC84A' },
  { label: 'Tabular (XGBoost/LightGBM)', value: 12, color: '#1ABFA1' },
  { label: 'LLM Router', value: 1, color: '#3A8C2F' },
];

// ── Trust Badges ──────────────────────────────────────────────────────────────

export const TRUST_BADGES = ['No credit card required', '14-day free trial', 'Cancel anytime'];

// ── LLM Advisory Features ─────────────────────────────────────────────────────

export const LLM_FEATURES = [
  'Multilingual',
  'Context-Aware Router',
  'Explainable AI',
  'Strategic Planning',
];
