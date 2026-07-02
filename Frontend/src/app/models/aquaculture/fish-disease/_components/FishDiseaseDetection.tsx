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
import { getFishDiseaseDetectionHistory, predictFishDiseaseDetection } from '@/lib/api/Aquaculture';
import { toAnalyzerFromLabels } from '@/lib/utils/predictionDisplay';

async function runFishDiseaseAnalysis(file: File, bump: () => void) {
  const res = await predictFishDiseaseDetection(file);
  bump();
  return toAnalyzerFromLabels(
    res.result,
    res.llmEnhancement,
    ['predicted_disease', 'predicted_class', 'label'],
    /healthy|no disease|normal/i,
  );
}

const FISH_NEGATIVE_PALETTE = {
  border: 'rgba(74,158,170,0.4)',
  stripe: 'linear-gradient(90deg, #1F6B7A 0%, #4A9EAA 100%)',
  title: '#4A9EAA',
  label: 'rgba(74,158,170,0.85)',
  chipBg: 'rgba(74,158,170,0.16)',
  chipColor: '#4A9EAA',
};

export default function FishDiseaseDetection() {
  const [histTok, setHistTok] = useState(0);
  const bump = () => setHistTok((t) => t + 1);
  const loadPage = useCallback(
    (page: number, pageSize: number) => getFishDiseaseDetectionHistory(page, pageSize),
    [],
  );
  return (
    <AquaImageAnalyzerTool
      icon={Fish}
      title="Fish Disease"
      accentTitle="Detection"
      description="Upload a fish image to diagnose diseases through AI-powered computer vision analysis."
      uploadLabel="Fish Image Upload"
      uploadTitle="Drag and drop your fish image"
      previewAlt="Uploaded fish"
      analyzeButtonLabel="Analyze Fish"
      analyzingLabel="Analyzing Image..."
      resultLabel="Diagnosis Result"
      runAnalysis={(file) => runFishDiseaseAnalysis(file, bump)}
      negativePalette={FISH_NEGATIVE_PALETTE}
      footer={
        <ModulePredictionHistoryPanel
          domain="aquaculture"
          title="Fish disease detection history"
          loadPage={loadPage}
          refreshToken={histTok}
        />
      }
    />
  );
}
