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
import { getFishTypeDetectionHistory, predictFishTypeDetection } from '@/lib/api/Aquaculture';
import { toAnalyzerFromFishType } from '@/lib/utils/predictionDisplay';

async function runFishTypeAnalysis(file: File, bump: () => void) {
  const res = await predictFishTypeDetection(file);
  bump();
  return toAnalyzerFromFishType(res.result, res.llmEnhancement);
}

export default function FishTypePrediction() {
  const [histTok, setHistTok] = useState(0);
  const bump = () => setHistTok((t) => t + 1);
  const loadPage = useCallback(
    (page: number, pageSize: number) => getFishTypeDetectionHistory(page, pageSize),
    [],
  );
  return (
    <AquaImageAnalyzerTool
      icon={Fish}
      title="Fish Type"
      accentTitle="Prediction"
      description="Upload a fish image to classify species using the production aquaculture vision model."
      uploadLabel="Fish Image Upload"
      uploadTitle="Drag and drop your fish image"
      previewAlt="Uploaded fish"
      analyzeButtonLabel="Predict Fish Type"
      analyzingLabel="Classifying Fish Type..."
      resultLabel="Prediction Result"
      runAnalysis={(file) => runFishTypeAnalysis(file, bump)}
      analyzeIcon={Fish}
      footer={
        <ModulePredictionHistoryPanel
          domain="aquaculture"
          title="Fish type prediction history"
          loadPage={loadPage}
          refreshToken={histTok}
        />
      }
    />
  );
}
