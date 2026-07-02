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
import {
  getFruitRipenessPredictionHistory,
  predictFruitRipenessPrediction,
} from '@/lib/api/Agriculture';
import { toAnalyzerFromRipeness } from '@/lib/utils/predictionDisplay';

async function runRipenessAnalysis(file: File, bump: () => void) {
  const res = await predictFruitRipenessPrediction(file);
  bump();
  return toAnalyzerFromRipeness(res.result, res.llmEnhancement);
}

export default function FruitsRipenessDetection() {
  const [histTok, setHistTok] = useState(0);
  const bump = () => setHistTok((t) => t + 1);
  const loadPage = useCallback(
    (page: number, pageSize: number) => getFruitRipenessPredictionHistory(page, pageSize),
    [],
  );
  return (
    <AgroImageAnalyzerTool
      icon={ScanSearch}
      title="Fruits Ripeness"
      accentTitle="Detection"
      description="Upload a fruit image to evaluate ripeness state using the production vision model."
      uploadTitle="Drag and drop your fruit image"
      analyzeButtonLabel="Detect Ripeness"
      analyzingLabel="Evaluating Ripeness..."
      resultLabel="Ripeness Result"
      runAnalysis={(file) => runRipenessAnalysis(file, bump)}
      footer={
        <ModulePredictionHistoryPanel
          domain="agriculture"
          title="Fruit ripeness history"
          loadPage={loadPage}
          refreshToken={histTok}
        />
      }
    />
  );
}
