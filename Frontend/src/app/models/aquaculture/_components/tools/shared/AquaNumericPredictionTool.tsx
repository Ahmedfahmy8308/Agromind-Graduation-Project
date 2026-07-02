/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import type { ReactNode } from 'react';
import NumericPredictionTool, {
  type NumericFieldConfig,
  type NumericPredictionResult,
  type NumericPredictionPalette,
  type NumericPredictionTheme,
} from '@/components/shared/NumericPredictionTool';
import { MODULE_THEMES } from '@/lib/themes/module-themes';
import type { LucideIcon } from 'lucide-react';

export type AquaNumericFieldConfig = NumericFieldConfig;

const M = MODULE_THEMES.aquaculture;
const AQUA_THEME: NumericPredictionTheme = {
  inputTheme: {
    primary: M.primary,
    primaryFaded: M.primaryFaded,
    background: M.background,
    backgroundFocused: M.backgroundFocused,
    textColor: M.textColor,
    textFaded: M.textFaded,
    errorColor: M.errorColor,
  },
  gradient: M.gradient,
  primary: M.primary,
  cardBg: 'rgba(5,35,49,0.85)',
  cardBorder: '1px solid rgba(122,210,210,0.14)',
  textColor: '#E0F0F0',
  textFaded: 'rgba(224,240,240,0.50)',
  cssPrefix: 'aqua',
};

interface AquaNumericPredictionToolProps {
  icon: LucideIcon;
  title: string;
  accentTitle: string;
  description: string;
  inputSectionLabel: string;
  submitLabel: string;
  submittingLabel: string;
  resultLabel: string;
  fields: readonly AquaNumericFieldConfig[];
  runPrediction?: (values: Record<string, number>) => NumericPredictionResult;
  predictAsync?: (values: Record<string, number>) => Promise<NumericPredictionResult>;
  submitIcon?: LucideIcon;
  negativePalette?: NumericPredictionPalette;
  loadingDelayMs?: number;
  footer?: ReactNode;
}

export default function AquaNumericPredictionTool(props: AquaNumericPredictionToolProps) {
  return <NumericPredictionTool {...props} theme={AQUA_THEME} />;
}
