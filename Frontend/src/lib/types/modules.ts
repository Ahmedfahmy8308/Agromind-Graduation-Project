/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { LucideIcon } from 'lucide-react';

// ── Module Types ──────────────────────────────────────────────────────────────

export type ModuleId = 'agriculture' | 'aquaculture' | 'energy' | 'weather' | 'llm';

export type ActiveModuleId = Exclude<ModuleId, 'llm'>;

export interface Module {
  id: string;
  icon: LucideIcon;
  color: string;
  name: string;
  description: string;
  bullets: string[];
  tags: string[];
  image: string;
}

export interface OnboardingModule {
  id: ModuleId;
  accent: string;
  accentRgb: string;
  hoverStrip: string;
  icon: LucideIcon;
  title: string;
  subtitle: string;
  tags: string[];
  models: string;
}

// ── Model Types ───────────────────────────────────────────────────────────────

export interface ModelType {
  label: string;
  value: number;
  color: string;
}

// ── Feature Types ─────────────────────────────────────────────────────────────

export interface Feature {
  icon: LucideIcon;
  title: string;
  count: string;
  desc: string;
  color: string;
}

// ── Step Types ────────────────────────────────────────────────────────────────

export interface Step {
  step: string;
  icon: LucideIcon;
  title: string;
  desc: string;
  color: string;
}
