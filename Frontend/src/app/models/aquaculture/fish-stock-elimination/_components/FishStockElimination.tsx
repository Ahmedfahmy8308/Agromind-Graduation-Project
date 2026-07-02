/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useState } from 'react';
import { Fish } from 'lucide-react';
import AquaImageAnalyzerTool from '@/app/models/aquaculture/_components/tools/shared/AquaImageAnalyzerTool';
import { ModulePredictionHistoryPanel } from '@/components/shared/ModulePredictionHistoryPanel';
import { getFishStockEliminationHistory, predictFishStockElimination } from '@/lib/api/Aquaculture';
import { toAnalyzerFromStockElimination } from '@/lib/utils/predictionDisplay';

async function runFishStockElimination(file: File, bump: () => void) {
  const formData = new FormData();
  formData.append('image', file);
  const res = await predictFishStockElimination(formData);
  bump();
  return toAnalyzerFromStockElimination(res.result, res.llmEnhancement, 'fish');
}

const FISH_SE_PALETTE = {
  border: 'rgba(74,158,170,0.4)',
  stripe: 'linear-gradient(90deg, #1F6B7A 0%, #4A9EAA 100%)',
  title: '#4A9EAA',
  label: 'rgba(74,158,170,0.85)',
  chipBg: 'rgba(74,158,170,0.16)',
  chipColor: '#4A9EAA',
};

export default function FishStockElimination() {
  const [histTok, setHistTok] = useState(0);
  const bump = () => setHistTok((t) => t + 1);
  const loadPage = useCallback(
    (page: number, pageSize: number) => getFishStockEliminationHistory(page, pageSize),
    [],
  );
  return (
    <AquaImageAnalyzerTool
      icon={Fish}
      title="Fish Stock"
      accentTitle="Estimation"
      description="Upload an image to detect, segment, and count fish stock."
      uploadLabel="Fish Image Upload"
      uploadTitle="Drag and drop your fish image"
      previewAlt="Uploaded fish"
      analyzeButtonLabel="Analyze Stock"
      analyzingLabel="Analyzing Image..."
      resultLabel="Detection Result"
      runAnalysis={(file) => runFishStockElimination(file, bump)}
      negativePalette={FISH_SE_PALETTE}
      footer={
        <ModulePredictionHistoryPanel
          domain="aquaculture"
          title="Fish stock estimation history"
          loadPage={loadPage}
          refreshToken={histTok}
        />
      }
    />
  );
}
