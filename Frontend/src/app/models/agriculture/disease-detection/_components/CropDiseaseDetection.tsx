/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useState } from 'react';
import { ScanSearch } from 'lucide-react';
import AgroImageAnalyzerTool from '@/app/models/agriculture/_components/tools/shared/AgroImageAnalyzerTool';
import { ModulePredictionHistoryPanel } from '@/components/shared/ModulePredictionHistoryPanel';
import { getCropDiseaseDetectionHistory, predictCropDiseaseDetection } from '@/lib/api/Agriculture';
import { toAnalyzerFromLabels } from '@/lib/utils/predictionDisplay';

async function runCropDiseaseAnalysis(file: File, bump: () => void) {
  const res = await predictCropDiseaseDetection(file);
  bump();
  return toAnalyzerFromLabels(
    res.result,
    res.llmEnhancement,
    ['predicted_class', 'predicted_disease', 'label'],
    /healthy|no disease|normal/i,
  );
}

export default function CropDiseaseDetection() {
  const [histTok, setHistTok] = useState(0);
  const bump = () => setHistTok((t) => t + 1);
  const loadPage = useCallback(
    (page: number, pageSize: number) => getCropDiseaseDetectionHistory(page, pageSize),
    [],
  );
  return (
    <AgroImageAnalyzerTool
      icon={ScanSearch}
      title="Crop Disease"
      accentTitle="Detection"
      description="Upload a leaf or plant image to diagnose diseases through AI-powered computer vision analysis."
      uploadTitle="Drag & drop your plant image here"
      uploadSubtitle="Supported: JPG, PNG, WEBP — Max 10 MB"
      analyzeButtonLabel="Analyze Plant"
      analyzingLabel="Analyzing Image..."
      resultLabel="Diagnosis Result"
      runAnalysis={(file) => runCropDiseaseAnalysis(file, bump)}
      footer={
        <ModulePredictionHistoryPanel
          domain="agriculture"
          title="Crop disease detection history"
          loadPage={loadPage}
          refreshToken={histTok}
        />
      }
    />
  );
}
