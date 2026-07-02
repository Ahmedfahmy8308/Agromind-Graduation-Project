/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import type { ReactNode } from 'react';
import ImageAnalyzerTool, {
  type ImageAnalyzerResult,
  type ResultPalette,
  type ImageAnalyzerTheme,
} from '@/components/shared/ImageAnalyzerTool';
import { IMAGE_ANALYZER_THEMES } from '@/lib/themes/module-themes';
import type { LucideIcon } from 'lucide-react';

export type AquaImageAnalyzerResult = ImageAnalyzerResult;
export type AquaResultPalette = ResultPalette;

interface AquaImageAnalyzerToolProps {
  icon: LucideIcon;
  title: string;
  accentTitle: string;
  description: string;
  uploadLabel: string;
  uploadTitle: string;
  previewAlt: string;
  analyzeButtonLabel: string;
  analyzingLabel: string;
  resultLabel: string;
  runAnalysis: (file: File) => AquaImageAnalyzerResult | Promise<AquaImageAnalyzerResult>;
  analyzeIcon?: LucideIcon;
  negativePalette?: AquaResultPalette;
  neutralPalette?: AquaResultPalette;
  footer?: ReactNode;
}

const THEME: ImageAnalyzerTheme = IMAGE_ANALYZER_THEMES.aquaculture;

export default function AquaImageAnalyzerTool({ footer, ...props }: AquaImageAnalyzerToolProps) {
  return (
    <ImageAnalyzerTool
      {...props}
      theme={THEME}
      footer={footer}
      neutralPalette={props.neutralPalette}
      negativePalette={props.negativePalette}
    />
  );
}
