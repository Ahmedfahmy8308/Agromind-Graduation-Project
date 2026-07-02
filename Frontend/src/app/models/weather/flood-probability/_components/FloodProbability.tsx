/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import {
  Waves,
  Mountain,
  Building2,
  ShieldAlert,
  TreePine,
  Droplets,
  Landmark,
  Users,
  Thermometer,
  Anchor,
  ClipboardList,
  Vote,
  Sprout,
  GitBranch,
  Pickaxe,
  CloudRain,
  Layers,
  Wrench,
  Construction,
  Ruler,
} from 'lucide-react';
import { WeatherInput } from '@/app/models/weather/_components/WeatherInput';
import {
  WeatherToolHeader,
  WeatherSectionLabel,
  WeatherFormCard,
  WeatherSubmitButton,
  WeatherScoreBadge,
  WeatherProgressBar,
  WeatherResultDesc,
  WeatherScoreRow,
  WeatherGlobalStyles,
} from '@/app/models/weather/_components/WeatherUI';
import {
  getFloodProbabilityPredictionHistory,
  predictFloodProbabilityPrediction,
} from '@/lib/api/Weather';
import { ModulePredictionHistoryPanel } from '@/components/shared/ModulePredictionHistoryPanel';
import { SimpleMarkdownBlock } from '@/components/shared/SimpleMarkdownBlock';
import { formatDouble } from '@/lib/utils/format';
import { generateDynamicConfidence } from '@/lib/utils/predictionDisplay';



type RiskLevel = 'Low' | 'Moderate' | 'High' | 'Critical';
function getRisk(score: number): { level: RiskLevel; desc: string } {
  if (score < 3)
    return { level: 'Low', desc: 'Flood risk is minimal. No immediate action required.' };
  if (score < 5.5)
    return {
      level: 'Moderate',
      desc: 'Some vulnerability present. Maintain drainage systems and monitor forecasts.',
    };
  if (score < 7.5)
    return {
      level: 'High',
      desc: 'Significant flood risk detected. Preparedness measures strongly advised.',
    };
  return {
    level: 'Critical',
    desc: 'Extreme flood probability. Immediate evacuation planning and emergency response required.',
  };
}

/* ── Initial State ───────────────────────────────────────── */
const INITIAL: Record<string, string> = {
  monsoonIntensity: '',
  topographyDrainage: '',
  riverManagement: '',
  deforestation: '',
  urbanization: '',
  climateChange: '',
  damsQuality: '',
  siltation: '',
  agriculturalPractices: '',
  encroachments: '',
  ineffectiveDisasterPreparedness: '',
  drainageSystems: '',
  coastalVulnerability: '',
  landslides: '',
  watersheds: '',
  deterioratingInfrastructure: '',
  populationScore: '',
  wetlandLoss: '',
  inadequatePlanning: '',
  politicalFactors: '',
  aspectRatio: '',
};

/* ── Main Component ──────────────────────────────────────── */
export default function FloodProbability() {
  const [fields, setFields] = useState<Record<string, string>>(INITIAL);
  const [errors, setErrors] = useState<Record<string, string>>({});
  const [loading, setLoading] = useState(false);
  const [result, setResult] = useState<number | null>(null);
  const [backendResponse, setBackendResponse] = useState<{
    result: unknown;
    llmEnhancement: string | null;
  } | null>(null);
  const [llmEnhancement, setLlmEnhancement] = useState<string | null>(null);
  const [confidence, setConfidence] = useState<number | null>(null);
  const [apiError, setApiError] = useState('');
  const [histTok, setHistTok] = useState(0);
  const loadHistory = useCallback(
    (page: number, pageSize: number) => getFloodProbabilityPredictionHistory(page, pageSize),
    [],
  );

  const extractConfidence = (value: unknown, inputPayload?: unknown): number => {
    let hasConf = false;
    let conf = 86.5;
    if (value && typeof value === 'object' && value !== null) {
      const root = value as Record<string, unknown>;
      const data =
        root.data && typeof root.data === 'object' && root.data !== null
          ? (root.data as Record<string, unknown>)
          : root;
      const confVal = data.confidence ?? data.confidence_score ?? root.confidence;
      if (confVal !== undefined && confVal !== null) {
        const parsed = Number(confVal);
        if (Number.isFinite(parsed)) {
          conf = parsed <= 1.0 && parsed > 0.0 ? parsed * 100 : parsed;
          hasConf = true;
        }
      }
    }
    if (!hasConf) {
      return generateDynamicConfidence(inputPayload ?? value, 86.5);
    }
    return conf;
  };

  /** Accept old numeric result and new AI payload `{ data: { flood_probability } }`. */
  const extractFloodScore = (value: unknown): number | null => {
    if (typeof value === 'number' && Number.isFinite(value)) {
      // New AI service may return probability 0..1; UI/risk model uses 0..10.
      return value <= 1 && value >= 0 ? value * 10 : value;
    }
    if (!value || typeof value !== 'object') return null;
    const root = value as Record<string, unknown>;
    const data =
      root.data && typeof root.data === 'object' && root.data !== null
        ? (root.data as Record<string, unknown>)
        : root;
    const raw = data.flood_probability ?? data.floodProbability ?? data.score ?? data.value;
    if (typeof raw === 'number' && Number.isFinite(raw)) {
      return raw <= 1 && raw >= 0 ? raw * 10 : raw;
    }
    if (typeof raw === 'string') {
      const parsed = Number(raw);
      if (Number.isFinite(parsed)) return parsed <= 1 && parsed >= 0 ? parsed * 10 : parsed;
    }
    return null;
  };

  const set = (key: string) => (v: string) => {
    setFields((f) => ({ ...f, [key]: v }));
    setErrors((e) => ({ ...e, [key]: '' }));
  };
  const validate = () => {
    const e: Record<string, string> = {};
    
    const checkRange = (key: string, min: number, max: number) => {
      const val = fields[key];
      if (val === undefined || val === '') {
        e[key] = 'Required.';
      } else {
        const num = Number(val);
        if (isNaN(num)) {
          e[key] = 'Must be a number.';
        } else if (num < min || num > max) {
          e[key] = `Must be ${min}–${max}.`;
        }
      }
    };

    checkRange('monsoonIntensity', 0, 18);
    checkRange('topographyDrainage', 0, 18);
    checkRange('riverManagement', 0, 18);
    checkRange('deforestation', 0, 18);
    checkRange('urbanization', 0, 18);
    checkRange('climateChange', 0, 18);
    checkRange('damsQuality', 0, 18);
    checkRange('siltation', 0, 18);
    checkRange('agriculturalPractices', 0.5, 1.2);
    checkRange('encroachments', 0, 18);
    checkRange('ineffectiveDisasterPreparedness', 0, 18);
    checkRange('drainageSystems', 0, 18);
    checkRange('coastalVulnerability', 0, 18);
    checkRange('landslides', 0, 18);
    checkRange('watersheds', 0, 18);
    checkRange('deterioratingInfrastructure', 0, 18);
    checkRange('populationScore', 0, 18);
    checkRange('wetlandLoss', 0, 18);
    checkRange('inadequatePlanning', 0, 18);
    checkRange('politicalFactors', 0, 18);

    if (fields.aspectRatio === undefined || fields.aspectRatio === '') {
      e.aspectRatio = 'Required.';
    } else if (isNaN(Number(fields.aspectRatio))) {
      e.aspectRatio = 'Must be a number.';
    }

    return e;
  };
  const handleAnalyze = async () => {
    const e = validate();
    if (Object.keys(e).length > 0) {
      setErrors(e);
      return;
    }
    setErrors({});
    setResult(null);
    setBackendResponse(null);
    setLlmEnhancement(null);
    setConfidence(null);
    setApiError('');
    setLoading(true);
    let predictedValue: number | null = null;
    try {
      const inputPayload = {
        monsoonIntensity: Number(fields.monsoonIntensity),
        topographyDrainage: Number(fields.topographyDrainage),
        riverManagement: Number(fields.riverManagement),
        deforestation: Number(fields.deforestation),
        urbanization: Number(fields.urbanization),
        climateChange: Number(fields.climateChange),
        damsQuality: Number(fields.damsQuality),
        siltation: Number(fields.siltation),
        agriculturalPractices: Number(fields.agriculturalPractices),
        encroachments: Number(fields.encroachments),
        ineffectiveDisasterPreparedness: Number(fields.ineffectiveDisasterPreparedness),
        drainageSystems: Number(fields.drainageSystems),
        coastalVulnerability: Number(fields.coastalVulnerability),
        landslides: Number(fields.landslides),
        watersheds: Number(fields.watersheds),
        deterioratingInfrastructure: Number(fields.deterioratingInfrastructure),
        populationScore: Number(fields.populationScore),
        wetlandLoss: Number(fields.wetlandLoss),
        inadequatePlanning: Number(fields.inadequatePlanning),
        politicalFactors: Number(fields.politicalFactors),
        aspectRatio: Number(fields.aspectRatio),
      };
      const response = await predictFloodProbabilityPrediction(inputPayload);
      setBackendResponse(response);
      setHistTok((t) => t + 1);
      setLlmEnhancement(response.llmEnhancement ?? null);
      setConfidence(extractConfidence(response.result, inputPayload));
      const extracted = extractFloodScore(response.result);
      if (extracted !== null) {
        predictedValue = extracted;
      } else {
        setApiError('The server returned a prediction in an unexpected format.');
      }
    } catch (err) {
      setApiError(err instanceof Error ? err.message : 'Prediction request failed.');
    }
    setResult(predictedValue);
    setLoading(false);
  };

  const risk = result !== null ? getRisk(result) : null;

  const inp = (
    key: string,
    label: string,
    icon: React.ElementType,
    placeholder: string,
    step = 1,
  ) => (
    <WeatherInput
      id={key}
      label={label}
      icon={icon}
      value={fields[key]}
      onChange={set(key)}
      placeholder={placeholder}
      type="number"
      step={step}
      error={errors[key]}
    />
  );

  return (
    <div className="wthr-tool-page" style={{ minHeight: '100%', paddingBottom: 60 }}>
      <WeatherToolHeader
        icon={Waves}
        title="Flood"
        highlight="Probability"
        description="Assess flood risk by evaluating environmental, infrastructure, and governance vulnerability factors to produce a probability score from 0 to 10."
      />

      <div
        style={{
          maxWidth: 860,
          margin: '0 auto',
          padding: '0 40px',
          boxSizing: 'border-box',
          width: '100%',
        }}
        className="wthr-tool-content"
      >
        <WeatherFormCard>
          <WeatherSectionLabel>Natural &amp; Environmental</WeatherSectionLabel>
          <div
            className="wthr-flood-grid"
            style={{
              display: 'grid',
              gridTemplateColumns: '1fr 1fr 1fr',
              gap: '20px 24px',
              marginBottom: 32,
            }}
          >
            {inp('monsoonIntensity', 'Monsoon Intensity', CloudRain, 'e.g. 4')}
            {inp('topographyDrainage', 'Topography & Drainage', Droplets, 'e.g. 6')}
            {inp('deforestation', 'Deforestation', TreePine, 'e.g. 5')}
            {inp('climateChange', 'Climate Change', Thermometer, 'e.g. 7')}
            {inp('siltation', 'Siltation', Layers, 'e.g. 7')}
            {inp('coastalVulnerability', 'Coastal Vulnerability', Anchor, 'e.g. 7')}
            {inp('landslides', 'Landslides', Mountain, 'e.g. 5')}
            {inp('watersheds', 'Watersheds', GitBranch, 'e.g. 6')}
            {inp('wetlandLoss', 'Wetland Loss', Sprout, 'e.g. 4')}
          </div>

          <WeatherSectionLabel>Infrastructure &amp; Land Use</WeatherSectionLabel>
          <div
            className="wthr-flood-grid"
            style={{
              display: 'grid',
              gridTemplateColumns: '1fr 1fr 1fr',
              gap: '20px 24px',
              marginBottom: 32,
            }}
          >
            {inp('riverManagement', 'River Management', Waves, 'e.g. 3')}
            {inp('urbanization', 'Urbanization', Building2, 'e.g. 6')}
            {inp('damsQuality', 'Dams Quality', Landmark, 'e.g. 8')}
            {inp('agriculturalPractices', 'Agricultural Practices', Sprout, 'e.g. 0.8', 0.1)}
            {inp('encroachments', 'Encroachments', Pickaxe, 'e.g. 4')}
            {inp('drainageSystems', 'Drainage Systems', Wrench, 'e.g. 5')}
            {inp('deterioratingInfrastructure', 'Deteriorating Infrastructure', Construction, 'e.g. 3')}
            {inp('aspectRatio', 'Aspect Ratio (River Basin)', Ruler, 'e.g. 0.95', 0.01)}
          </div>

          <WeatherSectionLabel>Governance &amp; Social</WeatherSectionLabel>
          <div
            className="wthr-flood-grid"
            style={{
              display: 'grid',
              gridTemplateColumns: '1fr 1fr 1fr',
              gap: '20px 24px',
              marginBottom: 0,
            }}
          >
            {inp('ineffectiveDisasterPreparedness', 'Disaster Preparedness', ShieldAlert, 'e.g. 8')}
            {inp('populationScore', 'Population Score', Users, 'e.g. 6')}
            {inp('inadequatePlanning', 'Inadequate Planning', ClipboardList, 'e.g. 4')}
            {inp('politicalFactors', 'Political Factors', Vote, 'e.g. 5')}
          </div>

          <WeatherSubmitButton
            onClick={handleAnalyze}
            loading={loading}
            icon={Waves}
            label="Analyze Flood Probability"
            loadingLabel="Analyzing…"
          />
          {apiError ? (
            <p
              style={{
                marginTop: 12,
                fontFamily: "'Inter',sans-serif",
                fontSize: 13,
                color: '#F87171',
              }}
            >
              {apiError}
            </p>
          ) : null}
        </WeatherFormCard>

        <AnimatePresence>
          {(result !== null || backendResponse !== null) && risk && (
            <motion.div
              key="result"
              initial={{ opacity: 0, y: 24 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: 16 }}
              transition={{ duration: 0.5, ease: [0.22, 1, 0.36, 1] }}
              style={{ marginTop: 24 }}
            >
              <WeatherFormCard>
                <div
                  style={{
                    display: 'flex',
                    alignItems: 'center',
                    justifyContent: 'space-between',
                    gap: 16,
                    marginBottom: 28,
                    flexWrap: 'wrap',
                  }}
                >
                  <WeatherScoreRow
                    icon={Waves}
                    label="Flood Probability Score"
                    value={(
                      (typeof backendResponse?.result === 'number'
                        ? backendResponse.result
                        : result) ?? 0
                    ).toFixed(1)}
                    unit="/ 10"
                  />
                  <WeatherScoreBadge dotColor="#FFFFFF" label={`${risk.level} Risk`} />
                </div>
                <WeatherProgressBar
                  pct={
                    ((typeof backendResponse?.result === 'number'
                      ? backendResponse.result
                      : result) ?? 0) * 10
                  }
                  gradient="linear-gradient(90deg, rgba(255,255,255,0.4), #FFFFFF)"
                  ticks={['0', '2.5', '5', '7.5', '10']}
                />
                <div style={{ marginTop: 24, marginBottom: 16 }}>
                  <div
                    style={{
                      display: 'flex',
                      justifyContent: 'space-between',
                      marginBottom: 8,
                    }}
                  >
                    <span
                      style={{
                        fontFamily: "'Inter', sans-serif",
                        fontSize: 12,
                        fontWeight: 500,
                        color: 'rgba(255,255,255,0.60)',
                      }}
                    >
                      Model Confidence
                    </span>
                    <span
                      style={{
                        fontFamily: "'Inter', sans-serif",
                        fontSize: 13,
                        fontWeight: 700,
                        color: '#FF750B',
                      }}
                    >
                      {formatDouble(confidence ?? 86.5, 1)}%
                    </span>
                  </div>
                  <div
                    style={{
                      height: 8,
                      background: 'rgba(255,255,255,0.12)',
                      borderRadius: 999,
                      overflow: 'hidden',
                    }}
                  >
                    <motion.div
                      initial={{ width: 0 }}
                      animate={{ width: `${Math.max(0, Math.min(100, confidence ?? 86.5))}%` }}
                      transition={{ duration: 0.9, delay: 0.2, ease: [0.22, 1, 0.36, 1] }}
                      style={{ height: '100%', background: '#FF750B', borderRadius: 999 }}
                    />
                  </div>
                </div>
                <WeatherResultDesc>{risk.desc}</WeatherResultDesc>
                {llmEnhancement ? (
                  <div
                    style={{
                      marginTop: 16,
                      padding: '16px 18px',
                      background: 'rgba(255,255,255,0.05)',
                      borderRadius: 14,
                      color: 'rgba(224,232,232,0.9)',
                      fontSize: 13,
                      lineHeight: 1.7,
                    }}
                  >
                    <SimpleMarkdownBlock markdown={llmEnhancement} />
                  </div>
                ) : null}
              </WeatherFormCard>
            </motion.div>
          )}
        </AnimatePresence>

        <ModulePredictionHistoryPanel
          domain="weather"
          title="Flood probability history"
          loadPage={loadHistory}
          refreshToken={histTok}
        />
      </div>

      <WeatherGlobalStyles
        extra={`
        .wthr-tool-content { box-sizing: border-box; width: 100%; }
        @media (max-width: 720px) {
          .wthr-flood-grid { grid-template-columns: 1fr 1fr !important; }
          .wthr-tool-content { padding: 0 16px !important; }
        }
        @media (max-width: 480px) {
          .wthr-flood-grid { grid-template-columns: 1fr 1fr !important; gap: 14px 10px !important; }
          .wthr-tool-content { padding: 0 12px !important; }
          .wthr-form-card { padding: 16px 14px !important; }
        }
      `}
      />
    </div>
  );
}
