/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useState } from 'react';
import { AnimatePresence } from 'framer-motion';
import { Clock, Loader2, MapPin, Navigation, AlertCircle } from 'lucide-react';
import { generateDynamicConfidence } from '@/lib/utils/predictionDisplay';
import {
  WeatherToolHeader,
  WeatherFormCard,
  WeatherGlobalStyles,
} from '@/app/models/weather/_components/WeatherUI';
import {
  buildShortTermSeriesPayload,
  generateForecast,
  hourRowsFromShortTermResult,
  type HourRow,
} from './forecastUtils';
import { ForecastResult } from './ForecastResult';
import {
  getShortTermWeatherPredictionHistory,
  predictShortTermWeatherPrediction,
} from '@/lib/api/Weather';
import { ModulePredictionHistoryPanel } from '@/components/shared/ModulePredictionHistoryPanel';
import { SimpleMarkdownBlock } from '@/components/shared/SimpleMarkdownBlock';

type Phase = 'idle' | 'locating' | 'loading' | 'done' | 'error';

export default function ShortTermPrediction() {
  const [phase, setPhase] = useState<Phase>('idle');
  const [rows, setRows] = useState<HourRow[] | null>(null);
  const [locationLabel, setLocationLabel] = useState('');
  const [errMsg, setErrMsg] = useState('');
  const [manualCity, setManualCity] = useState('');
  const [inputFocused, setInputFocused] = useState(false);
  const [llmEnhancement, setLlmEnhancement] = useState<string | null>(null);
  const [apiError, setApiError] = useState('');
  const [histTok, setHistTok] = useState(0);
  const [confidence, setConfidence] = useState<number | null>(null);
  const loadHistory = useCallback(
    (page: number, pageSize: number) => getShortTermWeatherPredictionHistory(page, pageSize),
    [],
  );

  const runForecast = async (label: string, seed: number) => {
    setLocationLabel(label);
    setManualCity(label);
    setPhase('loading');
    setErrMsg('');
    setLlmEnhancement(null);
    setConfidence(null);
    setApiError('');
    try {
      const payload = buildShortTermSeriesPayload(seed);
      const response = await predictShortTermWeatherPrediction(payload);
      setHistTok((t) => t + 1);
      setLlmEnhancement(response.llmEnhancement ?? null);

      // Calculate confidence
      let conf = 86.0;
      let hasConf = false;
      const rawRes = response.result;
      if (rawRes && typeof rawRes === 'object') {
        const root = rawRes as Record<string, unknown>;
        const data = root.data && typeof root.data === 'object' && root.data !== null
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
        conf = generateDynamicConfidence(payload, 86.0);
      }
      setConfidence(conf);

      const mapped = hourRowsFromShortTermResult(response.result);
      if (mapped) {
        setRows(mapped);
        setPhase('done');
        return;
      }
      setRows(generateForecast(seed));
      setApiError('Server returned unexpected forecast format. Showing fallback chart.');
      setPhase('done');
    } catch (e) {
      const payload = buildShortTermSeriesPayload(seed);
      setConfidence(generateDynamicConfidence(payload, 86.0));
      setRows(generateForecast(seed));
      setLlmEnhancement(null);
      setApiError(
        e instanceof Error ? e.message : 'Forecast request failed. Showing fallback chart.',
      );
      setPhase('done');
    }
  };

  const handleDetect = () => {
    if (!navigator.geolocation) {
      setErrMsg('Geolocation is not supported.');
      setPhase('error');
      return;
    }
    setPhase('locating');
    setErrMsg('');
    navigator.geolocation.getCurrentPosition(
      async ({ coords: { latitude: lat, longitude: lon } }) => {
        const seed = Math.abs(Math.round(lat * 1000 + lon * 1000));
        let label = `${lat.toFixed(2)}°N, ${lon.toFixed(2)}°E`;
        try {
          const res = await fetch(
            `https://nominatim.openstreetmap.org/reverse?format=json&lat=${lat}&lon=${lon}`,
            { headers: { 'Accept-Language': 'en' } },
          );
          if (res.ok) {
            const { address: addr = {} } = await res.json();
            const city = addr.city ?? addr.town ?? addr.village ?? addr.county ?? addr.state ?? '';
            if (city) label = addr.country ? `${city}, ${addr.country}` : city;
          }
        } catch {
          /* fallback */
        }
        runForecast(label, seed);
      },
      () => {
        setErrMsg('Location access denied. Enter your city manually.');
        setPhase('error');
      },
    );
  };

  const handleManual = () => {
    const t = manualCity.trim();
    if (!t) return;
    setErrMsg('');
    runForecast(
      t,
      t.split('').reduce((a, c) => a + c.charCodeAt(0), 0),
    );
  };

  const reset = () => {
    setPhase('idle');
    setRows(null);
    setManualCity('');
    setErrMsg('');
    setLlmEnhancement(null);
    setConfidence(null);
  };
  const busy = phase === 'locating' || phase === 'loading';
  const locating = phase === 'locating';
  const loading = phase === 'loading';

  return (
    <div className="wthr-tool-page" style={{ minHeight: '100%', paddingBottom: 60 }}>
      <WeatherToolHeader
        icon={Clock}
        title="Short-Term Weather"
        highlight="Prediction"
        description="Enter a city or detect your location to predict the next 6 hours of temperature, humidity, pressure and wind."
      />

      <div
        className="wthr-tool-content"
        style={{ maxWidth: 780, margin: '0 auto', padding: '0 40px' }}
      >
        <WeatherFormCard>
          <p
            style={{
              fontFamily: "'Inter',sans-serif",
              fontWeight: 600,
              fontSize: 11,
              letterSpacing: '0.7px',
              textTransform: 'uppercase',
              color: '#FFFFFF',
              marginBottom: 20,
            }}
          >
            Location
          </p>

          {/* City input */}
          <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
            <label
              style={{
                fontFamily: "'Inter',sans-serif",
                fontWeight: 500,
                fontSize: 13,
                color: 'rgba(255,255,255,0.82)',
              }}
            >
              City Name
            </label>
            <div style={{ position: 'relative' }}>
              <div
                aria-hidden
                style={{
                  position: 'absolute',
                  left: 14,
                  top: '50%',
                  transform: 'translateY(-50%)',
                  color: inputFocused ? '#FFFFFF' : 'rgba(255,255,255,0.70)',
                  pointerEvents: 'none',
                  display: 'flex',
                  transition: 'color 0.2s',
                }}
              >
                <MapPin size={15} />
              </div>
              <input
                id="city"
                type="text"
                placeholder="e.g. Cairo, London, Tokyo"
                value={manualCity}
                onChange={(e) => {
                  setManualCity(e.target.value);
                  setErrMsg('');
                }}
                onFocus={() => setInputFocused(true)}
                onBlur={() => setInputFocused(false)}
                autoComplete="off"
                style={{
                  boxSizing: 'border-box',
                  width: '100%',
                  height: 48,
                  background: inputFocused ? 'rgba(255,255,255,0.16)' : 'rgba(255,255,255,0.10)',
                  border: inputFocused
                    ? '1px solid rgba(255,255,255,0.50)'
                    : '1px solid rgba(255,255,255,0.22)',
                  borderRadius: 12,
                  color: '#FFF3EC',
                  fontFamily: "'Inter',sans-serif",
                  fontSize: 16,
                  padding: '0 16px 0 42px',
                  outline: 'none',
                  caretColor: '#FF750B',
                  transition: 'background 0.2s, border-color 0.2s',
                }}
              />
            </div>
          </div>

          {/* Error banner */}
          <AnimatePresence>
            {phase === 'error' && errMsg && (
              <div
                style={{
                  display: 'flex',
                  alignItems: 'center',
                  gap: 8,
                  background: 'rgba(255,117,11,0.10)',
                  border: '1px solid rgba(255,117,11,0.30)',
                  borderRadius: 10,
                  padding: '9px 14px',
                  marginTop: 10,
                }}
              >
                <AlertCircle size={14} color="#FF750B" />
                <span
                  style={{
                    fontFamily: "'Inter',sans-serif",
                    fontSize: 13,
                    color: 'rgba(255,243,236,0.80)',
                  }}
                >
                  {errMsg}
                </span>
              </div>
            )}
          </AnimatePresence>

          {/* Buttons */}
          <div style={{ display: 'flex', gap: 12, marginTop: 24, flexWrap: 'wrap' }}>
            <button
              onClick={handleManual}
              disabled={busy || !manualCity.trim()}
              style={{
                flex: 1,
                minWidth: 160,
                height: 52,
                border: 'none',
                borderRadius: 14,
                cursor: busy || !manualCity.trim() ? 'not-allowed' : 'pointer',
                background:
                  busy || !manualCity.trim()
                    ? 'rgba(192,103,34,0.35)'
                    : 'linear-gradient(135deg,#C06722 0%,#EDA268 100%)',
                color: '#FFFFFF',
                fontFamily: "'Inter',sans-serif",
                fontWeight: 700,
                fontSize: 15,
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                gap: 9,
                opacity: busy || !manualCity.trim() ? 0.6 : 1,
                transition: 'opacity 0.2s,background 0.2s',
              }}
            >
              {loading ? (
                <>
                  <Loader2 size={17} style={{ animation: 'spin 1s linear infinite' }} />
                  Predicting&hellip;
                </>
              ) : (
                <>
                  <Clock size={17} />
                  Predict 6 Hours
                </>
              )}
            </button>
            <button
              onClick={handleDetect}
              disabled={busy}
              style={{
                flex: 1,
                minWidth: 160,
                height: 52,
                background: 'rgba(255,255,255,0.07)',
                border: '1px solid rgba(255,255,255,0.15)',
                borderRadius: 14,
                cursor: busy ? 'not-allowed' : 'pointer',
                color: locating ? 'rgba(255,243,236,0.55)' : '#FFF3EC',
                fontFamily: "'Inter',sans-serif",
                fontWeight: 600,
                fontSize: 14,
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                gap: 9,
                transition: 'background 0.2s',
              }}
            >
              {locating ? (
                <>
                  <Loader2 size={16} style={{ animation: 'spin 1s linear infinite' }} />
                  Detecting&hellip;
                </>
              ) : (
                <>
                  <Navigation size={16} />
                  Use My Location
                </>
              )}
            </button>
          </div>

          {phase === 'done' && (
            <div style={{ marginTop: 14, textAlign: 'center' }}>
              <button
                onClick={reset}
                style={{
                  background: 'none',
                  border: 'none',
                  cursor: 'pointer',
                  fontFamily: "'Inter',sans-serif",
                  fontSize: 12,
                  color: 'rgba(255,243,236,0.38)',
                  textDecoration: 'underline',
                  padding: 0,
                }}
              >
                &#8635; New prediction
              </button>
            </div>
          )}
        </WeatherFormCard>

        <AnimatePresence>
          {rows && phase === 'done' && (
            <>
              <ForecastResult rows={rows} locationLabel={locationLabel} confidence={confidence} />
              {apiError ? (
                <div
                  style={{
                    marginTop: 16,
                    padding: '14px 16px',
                    background: 'rgba(255,255,255,0.08)',
                    borderRadius: 14,
                    color: '#F8B4B4',
                    fontSize: 13,
                    lineHeight: 1.6,
                  }}
                >
                  {apiError}
                </div>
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
            </>
          )}
        </AnimatePresence>

        <ModulePredictionHistoryPanel
          domain="weather"
          title="Short-term forecast history"
          loadPage={loadHistory}
          refreshToken={histTok}
        />
      </div>

      <WeatherGlobalStyles
        extra={`
        .wthr-forecast-row { display: grid; grid-template-columns: 110px 1fr 72px 96px 72px; align-items: center; gap: 8px; padding: 12px 18px; }
        .wthr-cell-hum, .wthr-cell-pres, .wthr-cell-wind { text-align: right; }
        .wthr-cell-wind > div { justify-content: flex-end; }
        .wthr-metric-label { display: none; }
        @media (max-width: 680px) {
          .wthr-result-inner { padding: 16px 12px 20px !important; }
          .wthr-forecast-row { grid-template-columns: 1fr 1fr; grid-template-rows: auto auto; gap: 10px 8px; padding: 12px 14px; }
          .wthr-cell-hour { grid-column: 1; grid-row: 1; } .wthr-cell-temp { grid-column: 2; grid-row: 1; }
          .wthr-cell-hum { grid-column: 1; grid-row: 2; text-align: left !important; }
          .wthr-cell-pres { grid-column: 2; grid-row: 2; text-align: right !important; }
          .wthr-cell-wind { display: none; }
          .wthr-metric-label { display: block; font-family: 'Inter',sans-serif; font-size: 10px; font-weight: 500; letter-spacing: 0.4px; text-transform: uppercase; color: rgba(255,243,236,0.40); margin-bottom: 2px; }
        }
        @media (max-width: 420px) {
          .wthr-forecast-row { grid-template-columns: 1fr 1fr 1fr; grid-template-rows: auto auto; gap: 8px; padding: 10px 12px; }
          .wthr-cell-hour { grid-column: 1 / 4; grid-row: 1; } .wthr-cell-temp { grid-column: 1 / 4; grid-row: 2; }
          .wthr-cell-hum { grid-column: 1; grid-row: 3; text-align: left !important; }
          .wthr-cell-pres { grid-column: 2; grid-row: 3; text-align: center !important; }
          .wthr-cell-wind { grid-column: 3; grid-row: 3; display: flex !important; justify-content: flex-end; }
        }
      `}
      />
    </div>
  );
}
