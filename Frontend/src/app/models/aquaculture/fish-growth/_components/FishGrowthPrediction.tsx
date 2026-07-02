/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useState } from 'react';
import { Ruler, Gauge, Waves } from 'lucide-react';
import AquaNumericPredictionTool, {
  type AquaNumericFieldConfig,
} from '@/app/models/aquaculture/_components/tools/shared/AquaNumericPredictionTool';
import { ModulePredictionHistoryPanel } from '@/components/shared/ModulePredictionHistoryPanel';
import { numericPredictionFromModuleResponse } from '@/components/shared/NumericPredictionTool';
import { getFishGrowthPredictionHistory, predictFishGrowthPrediction } from '@/lib/api/Aquaculture';
import type { FishGrowthPredictionRequest } from '@/lib/types/Aquaculture';

const FIELDS: readonly AquaNumericFieldConfig[] = [
  {
    key: 'length1',
    label: 'Length1',
    icon: Ruler,
    placeholder: 'e.g. 25.4',
    unit: 'cm',
    min: 0.1,
    max: 100,
    step: 0.01,
    hint: 'Primary fish length. (Range: 0.1 – 100 cm)',
  },
  {
    key: 'length2',
    label: 'Length2',
    icon: Ruler,
    placeholder: 'e.g. 27.6',
    unit: 'cm',
    min: 0.1,
    max: 100,
    step: 0.01,
    hint: 'Secondary fish length. (Range: 0.1 – 100 cm)',
  },
  {
    key: 'length3',
    label: 'Length3',
    icon: Ruler,
    placeholder: 'e.g. 30.2',
    unit: 'cm',
    min: 0.1,
    max: 100,
    step: 0.01,
    hint: 'Maximum fish length. (Range: 0.1 – 100 cm)',
  },
  {
    key: 'height',
    label: 'Height',
    icon: Waves,
    placeholder: 'e.g. 11.5',
    unit: 'cm',
    min: 0.1,
    max: 50,
    step: 0.01,
    hint: 'Body height at dorsal peak. (Range: 0.1 – 50 cm)',
  },
  {
    key: 'width',
    label: 'Width',
    icon: Gauge,
    placeholder: 'e.g. 4.2',
    unit: 'cm',
    min: 0.1,
    max: 50,
    step: 0.01,
    hint: 'Body width at thickest section. (Range: 0.1 – 50 cm)',
  },
];

export default function FishGrowthPrediction() {
  const [histTok, setHistTok] = useState(0);
  const loadPage = useCallback(
    (page: number, pageSize: number) => getFishGrowthPredictionHistory(page, pageSize),
    [],
  );

  const predictAsync = useCallback(async (values: Record<string, number>) => {
    // Core DTO currently uses legacy field names; map morphology inputs into those slots.
    const body: FishGrowthPredictionRequest = {
      weight: values.length1,
      length: values.length2,
      temperature: values.length3,
      do: values.height,
      ph: values.width,
      ammonia: 0,
      nitrate: 0,
      feedProvided: 0,
    };
    const res = await predictFishGrowthPrediction(body);
    setHistTok((t) => t + 1);
    return numericPredictionFromModuleResponse(res, 'fish-growth');
  }, []);

  return (
    <AquaNumericPredictionTool
      icon={Ruler}
      title="Fish Growth"
      accentTitle="Prediction"
      description="Estimate fish weight from morphometric measurements (length1/length2/length3/height/width) used by the production AI model."
      inputSectionLabel="Morphometric Inputs"
      submitLabel="Run prediction"
      submittingLabel="Calling model…"
      resultLabel="Prediction result"
      fields={FIELDS}
      predictAsync={predictAsync}
      submitIcon={Gauge}
      footer={
        <ModulePredictionHistoryPanel
          domain="aquaculture"
          title="Fish growth history"
          loadPage={loadPage}
          refreshToken={histTok}
        />
      }
    />
  );
}
