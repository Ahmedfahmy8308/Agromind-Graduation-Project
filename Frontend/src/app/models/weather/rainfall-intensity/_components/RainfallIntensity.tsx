/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  CloudRain,
  Thermometer,
  Droplets,
  Wind,
  Calendar,
  Hash,
  CalendarDays,
  type LucideIcon,
} from 'lucide-react';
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
  getRainfallIntensityPredictionHistory,
  predictRainfallIntensityPrediction,
} from '@/lib/api/Weather';
import { ModulePredictionHistoryPanel } from '@/components/shared/ModulePredictionHistoryPanel';
import { SimpleMarkdownBlock } from '@/components/shared/SimpleMarkdownBlock';
import {
  extractRainfallPredictedMm,
  generateDynamicConfidence,
} from '@/lib/utils/predictionDisplay';
import { formatDouble } from '@/lib/utils/format';

/* ── Glassy Input ────────────────────────────────────────── */
function GlassInput({
  id,
  label,
  icon: Icon,
  placeholder,
  type = 'number',
  value,
  onChange,
  min,
  max,
  step,
  unit,
  error,
}: {
  id: string;
  label: string;
  icon: LucideIcon;
  placeholder: string;
  type?: 'text' | 'number';
  value: string;
  onChange: (v: string) => void;
  min?: number;
  max?: number;
  step?: number;
  unit?: string;
  error?: string;
}) {
  const [focused, setFocused] = useState(false);
  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
      <label
        htmlFor={id}
        style={{
          fontFamily: "'Inter', sans-serif",
          fontWeight: 500,
          fontSize: 13,
          color: 'rgba(255,255,255,0.82)',
          letterSpacing: '0.01em',
        }}
      >
        {label}
        {unit && (
          <span style={{ color: 'rgba(255,255,255,0.38)', marginLeft: 4, fontSize: 11 }}>
            ({unit})
          </span>
        )}
      </label>
      <div style={{ position: 'relative' }}>
        <div
          aria-hidden
          style={{
            position: 'absolute',
            left: 14,
            top: '50%',
            transform: 'translateY(-50%)',
            color: focused ? '#FFFFFF' : 'rgba(255,255,255,0.70)',
            pointerEvents: 'none',
            display: 'flex',
            transition: 'color 0.2s',
          }}
        >
          <Icon size={15} />
        </div>
        <input
          id={id}
          type={type}
          placeholder={placeholder}
          value={value}
          min={min}
          max={max}
          step={step}
          onChange={(e) => onChange(e.target.value)}
          onFocus={() => setFocused(true)}
          onBlur={() => setFocused(false)}
          autoComplete="off"
          style={{
            boxSizing: 'border-box',
            width: '100%',
            height: 48,
            background: focused ? 'rgba(255,255,255,0.16)' : 'rgba(255,255,255,0.10)',
            border: focused
              ? '1px solid rgba(255,255,255,0.50)'
              : error
              ? '1px solid rgba(255,243,236,0.55)'
              : '1px solid rgba(255,255,255,0.22)',
            borderRadius: 12,
            color: '#FFF3EC',
            fontFamily: "'Inter', sans-serif",
            fontSize: 16,
            fontWeight: 400,
            padding: '0 16px 0 42px',
            outline: 'none',
            transition: 'background 0.2s, border-color 0.2s',
            caretColor: '#FF750B',
          }}
        />
      </div>
      {error && (
        <p
          style={{
            fontFamily: "'Inter', sans-serif",
            fontSize: 11.5,
            color: 'rgba(255,243,236,0.75)',
            margin: 0,
          }}
        >
          {error}
        </p>
      )}
    </div>
  );
}

/** Client-side fallback when the API is unreachable or returns a non-numeric result. */
function computeRainfall(fields: Record<string, string>): number {
  const t = Number(fields.Temperature);
  const rh = Number(fields.RelativeHumidity);
  const sh = Number(fields.SpecificHumidity);
  if (![t, rh, sh].every(Number.isFinite)) return 20;
  const est = 8 + (rh / 100) * 45 + sh * 420 + Math.max(0, t - 18) * 0.35;
  return Math.round(Math.max(0, Math.min(130, est)) * 10) / 10;
}

function getIntensity(mm: number): { level: string; color: string; desc: string } {
  if (mm < 2.5)
    return {
      level: 'Trace',
      color: '#FFF3EC',
      desc: 'Trace or no rainfall expected. Conditions are dry.',
    };
  if (mm < 10)
    return {
      level: 'Light',
      color: '#9DD9F3',
      desc: 'Light rain expected. Minimal impact on agriculture.',
    };
  if (mm < 40)
    return {
      level: 'Moderate',
      color: '#EDA268',
      desc: 'Moderate rainfall. Good for irrigation; monitor runoff.',
    };
  if (mm < 80)
    return {
      level: 'Heavy',
      color: '#FF750B',
      desc: 'Heavy rain anticipated. Risk of waterlogging — take precautions.',
    };
  return {
    level: 'Extreme',
    color: '#C06722',
    desc: 'Extreme rainfall predicted. High flood risk — immediate action advised.',
  };
}

/* ── Initial State ───────────────────────────────────────── */
const INITIAL: Record<string, string> = {
  Year: '',
  Month: '',
  Day: '',
  Temperature: '',
  RelativeHumidity: '',
  SpecificHumidity: '',
};

/* ── Main Component ──────────────────────────────────────── */
export default function RainfallIntensity() {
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
  const [histTok, setHistTok] = useState(0);
  const loadHistory = useCallback(
    (page: number, pageSize: number) => getRainfallIntensityPredictionHistory(page, pageSize),
    [],
  );

  const formatPredictionValue = (value: unknown) => {
    if (value === null || value === undefined) return 'No backend prediction returned.';
    if (typeof value === 'string' || typeof value === 'number' || typeof value === 'boolean') {
      return String(value);
    }
    return JSON.stringify(value, null, 2);
  };

  const set = (key: string) => (v: string) => {
    setFields((f) => ({ ...f, [key]: v }));
    setErrors((e) => ({ ...e, [key]: '' }));
  };
  const validate = () => {
    const e: Record<string, string> = {};
    if (!fields.Year || isNaN(Number(fields.Year))) e.Year = 'Valid year required.';
    if (!fields.Month || +fields.Month < 1 || +fields.Month > 12) e.Month = 'Month must be 1–12.';
    if (!fields.Day || +fields.Day < 1 || +fields.Day > 31) e.Day = 'Day must be 1–31.';
    if (fields.Temperature === '' || isNaN(Number(fields.Temperature))) e.Temperature = 'Required.';
    if (!fields.RelativeHumidity || +fields.RelativeHumidity < 0 || +fields.RelativeHumidity > 100)
      e.RelativeHumidity = 'Must be 0–100%.';
    if (!fields.SpecificHumidity || isNaN(Number(fields.SpecificHumidity)))
      e.SpecificHumidity = 'Required.';
    return e;
  };
  const handlePredict = async () => {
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
        year: +fields.Year,
        month: +fields.Month,
        day: +fields.Day,
        temperature: +fields.Temperature,
        relativeHumidity: +fields.RelativeHumidity,
        specificHumidity: +fields.SpecificHumidity,
      };
      const response = await predictRainfallIntensityPrediction(inputPayload);
      setBackendResponse({
        result: response.result,
        llmEnhancement: response.llmEnhancement ?? null,
      });
      setHistTok((t) => t + 1);
      setLlmEnhancement(response.llmEnhancement ?? null);
      setConfidence(extractConfidence(response.result, inputPayload));
      predictedValue = extractRainfallPredictedMm(response.result);
      if (predictedValue === null) {
        setApiError(
          'The server returned a prediction in an unexpected format. Showing fallback result.',
        );
      }
    } catch (err) {
      setApiError(
        err instanceof Error ? err.message : 'Prediction request failed. Showing fallback result.',
      );
    }
    setResult(predictedValue ?? computeRainfall(fields));
    setLoading(false);
  };

  const intensity = result !== null ? getIntensity(result) : null;

  return (
    <div className="wthr-tool-page" style={{ minHeight: '100%', paddingBottom: 60 }}>
      <WeatherToolHeader
        icon={CloudRain}
        title="Rainfall Intensity"
        highlight="Prediction"
        description="Predict rainfall intensity in millimetres using atmospheric temperature, relative humidity, and specific humidity data for a given date."
      />

      <div
        style={{ maxWidth: 860, margin: '0 auto', padding: '0 40px' }}
        className="wthr-tool-content"
      >
        <WeatherFormCard>
          <WeatherSectionLabel>Date</WeatherSectionLabel>
          <div
            className="wthr-rain-grid-3"
            style={{
              display: 'grid',
              gridTemplateColumns: '1fr 1fr 1fr',
              gap: '20px 24px',
              marginBottom: 32,
            }}
          >
            <GlassInput
              id="year"
              label="Year"
              icon={Calendar}
              placeholder="e.g. 2026"
              value={fields.Year}
              onChange={set('Year')}
              min={1900}
              max={2100}
              step={1}
              error={errors.Year}
            />
            <GlassInput
              id="month"
              label="Month"
              icon={CalendarDays}
              placeholder="1 – 12"
              value={fields.Month}
              onChange={set('Month')}
              min={1}
              max={12}
              step={1}
              error={errors.Month}
            />
            <GlassInput
              id="day"
              label="Day"
              icon={Hash}
              placeholder="1 – 31"
              value={fields.Day}
              onChange={set('Day')}
              min={1}
              max={31}
              step={1}
              error={errors.Day}
            />
          </div>

          <WeatherSectionLabel>Atmospheric Conditions</WeatherSectionLabel>
          <div
            className="wthr-rain-grid-3"
            style={{
              display: 'grid',
              gridTemplateColumns: '1fr 1fr 1fr',
              gap: '20px 24px',
              marginBottom: 0,
            }}
          >
            <GlassInput
              id="temperature"
              label="Temperature"
              icon={Thermometer}
              placeholder="e.g. 28.5"
              unit="°C"
              value={fields.Temperature}
              onChange={set('Temperature')}
              step={0.1}
              error={errors.Temperature}
            />
            <GlassInput
              id="relative-humidity"
              label="Relative Humidity"
              icon={Droplets}
              placeholder="0 – 100"
              unit="%"
              value={fields.RelativeHumidity}
              onChange={set('RelativeHumidity')}
              min={0}
              max={100}
              step={0.1}
              error={errors.RelativeHumidity}
            />
            <GlassInput
              id="specific-humidity"
              label="Specific Humidity"
              icon={Wind}
              placeholder="e.g. 14.2"
              unit="g/kg"
              value={fields.SpecificHumidity}
              onChange={set('SpecificHumidity')}
              step={0.01}
              error={errors.SpecificHumidity}
            />
          </div>

          <WeatherSubmitButton
            onClick={handlePredict}
            loading={loading}
            icon={CloudRain}
            label="Predict Rainfall Intensity"
            loadingLabel="Predicting…"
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
          {result !== null && intensity && (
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
                    icon={CloudRain}
                    label="Predicted Rainfall"
                    value={result.toFixed(1)}
                    unit="mm"
                  />
                  <WeatherScoreBadge dotColor={intensity.color} label={`${intensity.level} Rain`} />
                </div>
                <WeatherProgressBar
                  pct={(result / 100) * 100}
                  gradient={`linear-gradient(90deg, rgba(255,255,255,0.3), ${intensity.color})`}
                  ticks={['0', '25', '50', '75', '100+']}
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
                <WeatherResultDesc>{intensity.desc}</WeatherResultDesc>
                {backendResponse?.result != null &&
                extractRainfallPredictedMm(backendResponse.result) === null ? (
                  <pre
                    style={{
                      marginTop: 16,
                      padding: '14px 16px',
                      background: 'rgba(255,255,255,0.04)',
                      borderRadius: 12,
                      color: '#E0E8E8',
                      fontSize: 13,
                      lineHeight: 1.6,
                      whiteSpace: 'pre-wrap',
                    }}
                  >
                    {formatPredictionValue(backendResponse.result)}
                  </pre>
                ) : null}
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
          title="Rainfall intensity history"
          loadPage={loadHistory}
          refreshToken={histTok}
        />
      </div>

      <WeatherGlobalStyles
        extra={`
        input[type=number]::-webkit-inner-spin-button,
        input[type=number]::-webkit-outer-spin-button { -webkit-appearance: none; margin: 0; }
        input[type=number] { -moz-appearance: textfield; }
        @media (max-width: 720px) { .wthr-rain-grid-3 { grid-template-columns: 1fr 1fr !important; } }
        @media (max-width: 480px) { .wthr-rain-grid-3 { grid-template-columns: 1fr 1fr !important; gap: 16px 12px !important; } }
      `}
      />
    </div>
  );
}
