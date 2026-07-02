/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useState } from 'react';
import { Droplets, ThermometerSun, Activity, FlaskConical } from 'lucide-react';
import AquaNumericPredictionTool, {
  type AquaNumericFieldConfig,
} from '@/app/models/aquaculture/_components/tools/shared/AquaNumericPredictionTool';
import { ModulePredictionHistoryPanel } from '@/components/shared/ModulePredictionHistoryPanel';
import { numericPredictionFromModuleResponse } from '@/components/shared/NumericPredictionTool';
import {
  getWaterQualityPredictionHistory,
  predictWaterQualityPrediction,
} from '@/lib/api/Aquaculture';
import type { WaterQualityPredictionRequest } from '@/lib/types/Aquaculture';

const FIELDS: readonly AquaNumericFieldConfig[] = [
  {
    key: 'ph',
    label: 'pH',
    icon: FlaskConical,
    placeholder: 'e.g. 7.4',
    min: 6.5,
    max: 8.5,
    step: 0.01,
    hint: 'pH level (Range: 6.5 – 8.5)',
  },
  {
    key: 'temperature',
    label: 'Temperature',
    icon: ThermometerSun,
    placeholder: 'e.g. 28',
    unit: '°C',
    min: 20,
    max: 35,
    step: 0.01,
    hint: 'Water temperature (Range: 20 – 35 °C)',
  },
  {
    key: 'turbidity',
    label: 'Turbidity',
    icon: Droplets,
    placeholder: 'e.g. 25',
    min: 0,
    max: 50,
    step: 0.01,
    hint: 'Water turbidity (Range: 0 – 50 cm)',
  },
  {
    key: 'do',
    label: 'Dissolved oxygen',
    icon: Activity,
    placeholder: 'e.g. 6.8',
    unit: 'mg/L',
    min: 0,
    max: 14,
    step: 0.01,
    hint: 'Dissolved oxygen (Range: 0 – 14 mg/L)',
  },
  {
    key: 'nh3',
    label: 'Ammonia (NH₃)',
    icon: FlaskConical,
    placeholder: 'e.g. 0.05',
    unit: 'mg/L',
    min: 0,
    max: 0.5,
    step: 0.0001,
    hint: 'Ammonia level (Range: 0 – 0.5 mg/L)',
  },
  {
    key: 'no2',
    label: 'Nitrite (NO₂⁻)',
    icon: FlaskConical,
    placeholder: 'e.g. 0.08',
    unit: 'mg/L',
    min: 0,
    max: 1,
    step: 0.0001,
    hint: 'Nitrite level (Range: 0 – 1 mg/L)',
  },
  {
    key: 'no3',
    label: 'Phosphorus',
    icon: FlaskConical,
    placeholder: 'e.g. 0.05',
    unit: 'mg/L',
    min: 0,
    max: 0.1,
    step: 0.001,
    hint: 'Phosphorus level (Range: 0 – 0.1 mg/L)',
  },
];

export default function WaterQualityPrediction() {
  const [histTok, setHistTok] = useState(0);
  const loadPage = useCallback(
    (page: number, pageSize: number) => getWaterQualityPredictionHistory(page, pageSize),
    [],
  );

  const predictAsync = useCallback(async (values: Record<string, number>) => {
    const body: WaterQualityPredictionRequest = {
      ph: values.ph,
      temperature: values.temperature,
      turbidity: values.turbidity,
      do: values.do,
      nh3: values.nh3,
      no2: values.no2,
      no3: values.no3,
    };
    const res = await predictWaterQualityPrediction(body);
    setHistTok((t) => t + 1);
    return numericPredictionFromModuleResponse(res, 'water-quality');
  }, []);

  return (
    <AquaNumericPredictionTool
      icon={Droplets}
      title="Water Quality"
      accentTitle="Prediction"
      description="Seven parameters aligned with the Core API (`WaterQualityPredictionRequest`). Each run is stored with your inputs and JSON model output."
      inputSectionLabel="Water parameters"
      submitLabel="Run prediction"
      submittingLabel="Calling model…"
      resultLabel="Prediction result"
      fields={FIELDS}
      predictAsync={predictAsync}
      footer={
        <ModulePredictionHistoryPanel
          domain="aquaculture"
          title="Water quality history"
          loadPage={loadPage}
          refreshToken={histTok}
        />
      }
    />
  );
}
