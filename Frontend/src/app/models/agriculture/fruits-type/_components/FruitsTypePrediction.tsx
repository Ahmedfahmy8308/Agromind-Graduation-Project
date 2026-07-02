/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useState } from 'react';
import { Apple } from 'lucide-react';
import AgroImageAnalyzerTool from '@/app/models/agriculture/_components/tools/shared/AgroImageAnalyzerTool';
import { ModulePredictionHistoryPanel } from '@/components/shared/ModulePredictionHistoryPanel';
import { getFruitTypePredictionHistory, predictFruitTypePrediction } from '@/lib/api/Agriculture';
import { toAnalyzerFromFruitType } from '@/lib/utils/predictionDisplay';

async function runFruitTypeAnalysis(file: File, bump: () => void) {
  const res = await predictFruitTypePrediction(file);
  bump();
  return toAnalyzerFromFruitType(res.result, res.llmEnhancement);
}

export default function FruitsTypePrediction() {
  const [histTok, setHistTok] = useState(0);
  const bump = () => setHistTok((t) => t + 1);
  const loadPage = useCallback(
    (page: number, pageSize: number) => getFruitTypePredictionHistory(page, pageSize),
    [],
  );
  return (
    <AgroImageAnalyzerTool
      icon={Apple}
      title="Fruits Type"
      accentTitle="Prediction"
      description="Upload a fruit image to classify its fruit type using computer vision inference over the trained taxonomy."
      uploadTitle="Drag and drop your fruit image"
      analyzeButtonLabel="Predict Fruit Type"
      analyzingLabel="Classifying Fruit Type..."
      resultLabel="Prediction Result"
      runAnalysis={(file) => runFruitTypeAnalysis(file, bump)}
      footer={
        <ModulePredictionHistoryPanel
          domain="agriculture"
          title="Fruit type prediction history"
          loadPage={loadPage}
          refreshToken={histTok}
        />
      }
    />
  );
}
