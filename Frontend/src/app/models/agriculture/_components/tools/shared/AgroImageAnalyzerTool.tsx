/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import type { ReactNode } from 'react';
import ImageAnalyzerTool, {
  type ImageAnalyzerResult,
  type ImageAnalyzerTheme,
} from '@/components/shared/ImageAnalyzerTool';
import { IMAGE_ANALYZER_THEMES } from '@/lib/themes/module-themes';
import type { LucideIcon } from 'lucide-react';

export type AgroImageAnalyzerResult = ImageAnalyzerResult;

interface AgroImageAnalyzerToolProps {
  icon: LucideIcon;
  title: string;
  accentTitle: string;
  description: string;
  uploadTitle: string;
  uploadSubtitle?: string;
  analyzeButtonLabel: string;
  analyzingLabel: string;
  resultLabel: string;
  runAnalysis: (file: File) => AgroImageAnalyzerResult | Promise<AgroImageAnalyzerResult>;
  footer?: ReactNode;
}

const THEME: ImageAnalyzerTheme = IMAGE_ANALYZER_THEMES.agriculture;

export default function AgroImageAnalyzerTool({
  uploadTitle,
  footer,
  ...props
}: AgroImageAnalyzerToolProps) {
  return (
    <ImageAnalyzerTool
      {...props}
      uploadLabel="Image Upload"
      uploadTitle={uploadTitle}
      previewAlt="Uploaded image"
      theme={THEME}
      footer={footer}
    />
  );
}
