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
  getShrimpStockEliminationHistory,
  predictShrimpStockElimination,
} from '@/lib/api/Aquaculture';
import { toAnalyzerFromStockElimination } from '@/lib/utils/predictionDisplay';

async function runShrimpStockElimination(file: File, bump: () => void) {
  const formData = new FormData();
  formData.append('image', file);
  const res = await predictShrimpStockElimination(formData);
  bump();
  return toAnalyzerFromStockElimination(res.result, res.llmEnhancement, 'shrimp');
}

const SHRIMP_SE_PALETTE = {
  border: 'rgba(210,122,122,0.4)',
  stripe: 'linear-gradient(90deg, #7A2B2B 0%, #CB7777 100%)',
  title: '#CB7777',
  label: 'rgba(210,122,122,0.85)',
  chipBg: 'rgba(210,122,122,0.16)',
  chipColor: '#CB7777',
};

export default function ShrimpStockElimination() {
  const [histTok, setHistTok] = useState(0);
  const bump = () => setHistTok((t) => t + 1);
  const loadPage = useCallback(
    (page: number, pageSize: number) => getShrimpStockEliminationHistory(page, pageSize),
    [],
  );
  return (
    <AquaImageAnalyzerTool
      icon={Shrimp}
      title="Shrimp Stock"
      accentTitle="Estimation"
      description="Upload an image to detect, segment, and count shrimp stock."
      uploadLabel="Shrimp Image Upload"
      uploadTitle="Drag and drop your shrimp image"
      previewAlt="Uploaded shrimp"
      analyzeButtonLabel="Analyze Stock"
      analyzingLabel="Analyzing Image..."
      resultLabel="Detection Result"
      runAnalysis={(file) => runShrimpStockElimination(file, bump)}
      negativePalette={SHRIMP_SE_PALETTE}
      footer={
        <ModulePredictionHistoryPanel
          domain="aquaculture"
          title="Shrimp stock estimation history"
          loadPage={loadPage}
          refreshToken={histTok}
        />
      }
    />
  );
}
