/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useState } from 'react';
import { Shrimp } from 'lucide-react';
import AquaImageAnalyzerTool from '@/app/models/aquaculture/_components/tools/shared/AquaImageAnalyzerTool';
import { ModulePredictionHistoryPanel } from '@/components/shared/ModulePredictionHistoryPanel';
import {
  getShrimpDiseaseDetectionHistory,
  predictShrimpDiseaseDetection,
} from '@/lib/api/Aquaculture';
import { toAnalyzerFromLabels } from '@/lib/utils/predictionDisplay';

async function runShrimpDiseaseAnalysis(file: File, bump: () => void) {
  const res = await predictShrimpDiseaseDetection(file);
  bump();
  return toAnalyzerFromLabels(
    res.result,
    res.llmEnhancement,
    ['predicted_disease', 'predicted_class', 'label'],
    /healthy|no disease|normal/i,
  );
}

export default function ShrimpDiseaseDetection() {
  const [histTok, setHistTok] = useState(0);
  const bump = () => setHistTok((t) => t + 1);
  const loadPage = useCallback(
    (page: number, pageSize: number) => getShrimpDiseaseDetectionHistory(page, pageSize),
    [],
  );
  return (
    <AquaImageAnalyzerTool
      icon={Shrimp}
      title="Shrimp Disease"
      accentTitle="Detection"
      description="Upload a shrimp image to diagnose diseases through AI-powered computer vision analysis."
      uploadLabel="Shrimp Image Upload"
      uploadTitle="Drag and drop your shrimp image"
      previewAlt="Uploaded shrimp"
      analyzeButtonLabel="Analyze Shrimp"
      analyzingLabel="Analyzing Image..."
      resultLabel="Diagnosis Result"
      runAnalysis={(file) => runShrimpDiseaseAnalysis(file, bump)}
      footer={
        <ModulePredictionHistoryPanel
          domain="aquaculture"
          title="Shrimp disease detection history"
          loadPage={loadPage}
          refreshToken={histTok}
        />
      }
    />
  );
}
