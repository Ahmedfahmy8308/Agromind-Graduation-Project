/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { motion } from 'framer-motion';
import { Thermometer, Droplets, Gauge, Wind, MapPin } from 'lucide-react';
import { WeatherAccentCard } from '@/app/models/weather/_components/WeatherUI';
import { SkyIcon, TempBar, type HourRow } from './forecastUtils';

const LEGEND = [
  { icon: Thermometer, label: 'Temp °C' },
  { icon: Droplets, label: 'Humidity' },
  { icon: Gauge, label: 'Pressure' },
  { icon: Wind, label: 'Wind m/s' },
];

interface ForecastResultProps {
  rows: HourRow[];
  locationLabel: string;
  confidence: number | null;
}

export function ForecastResult({ rows, locationLabel, confidence }: ForecastResultProps) {
  return (
    <motion.div
      key="result"
      initial={{ opacity: 0, y: 28 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: 16 }}
      transition={{ duration: 0.55, ease: [0.22, 1, 0.36, 1] }}
      style={{ marginTop: 20 }}
    >
      <WeatherAccentCard innerClassName="wthr-result-inner">
        {/* Title row */}
        <div
          style={{
            display: 'flex',
            alignItems: 'flex-start',
            justifyContent: 'space-between',
            flexWrap: 'wrap',
            gap: 12,
            marginBottom: 28,
          }}
        >
          <div>
            <p
              style={{
                fontFamily: "'Inter', sans-serif",
                fontWeight: 600,
                fontSize: 11,
                letterSpacing: '0.7px',
                textTransform: 'uppercase',
                color: 'rgba(255,255,255,0.55)',
                margin: '0 0 6px',
              }}
            >
              6-Hour Forecast
            </p>
            <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
              <MapPin size={14} color="#EDA268" />
              <p
                style={{
                  fontFamily: "'Inter', sans-serif",
                  fontWeight: 800,
                  fontSize: 20,
                  color: '#FFFFFF',
                  margin: 0,
                }}
              >
                {locationLabel}
              </p>
            </div>
          </div>
          <div style={{ display: 'flex', flexWrap: 'wrap', gap: 6 }}>
            {LEGEND.map(({ icon: Icon, label }) => (
              <div
                key={label}
                style={{
                  display: 'flex',
                  alignItems: 'center',
                  gap: 5,
                  background: 'rgba(255,255,255,0.08)',
                  border: '1px solid rgba(255,255,255,0.12)',
                  borderRadius: 10,
                  padding: '4px 10px',
                }}
              >
                <Icon size={11} color="rgba(255,243,236,0.50)" />
                <span
                  style={{
                    fontFamily: "'Inter',sans-serif",
                    fontSize: 10,
                    color: 'rgba(255,243,236,0.55)',
                    whiteSpace: 'nowrap',
                  }}
                >
                  {label}
                </span>
              </div>
            ))}
          </div>
        </div>

        {/* Rows */}
        <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
          {rows.map((row, i) => (
            <motion.div
              key={row.label}
              className="wthr-forecast-row"
              initial={{ opacity: 0, x: -16 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ duration: 0.32, delay: 0.06 + i * 0.07, ease: [0.22, 1, 0.36, 1] }}
              style={{
                background: i % 2 === 0 ? 'rgba(255,255,255,0.06)' : 'rgba(255,255,255,0.03)',
                border: '1px solid rgba(255,255,255,0.07)',
                borderRadius: 14,
              }}
            >
              <div
                className="wthr-cell-hour"
                style={{ display: 'flex', alignItems: 'center', gap: 8 }}
              >
                <div
                  style={{
                    width: 30,
                    height: 30,
                    borderRadius: 9,
                    background: 'rgba(255,255,255,0.10)',
                    display: 'flex',
                    alignItems: 'center',
                    justifyContent: 'center',
                    flexShrink: 0,
                  }}
                >
                  <SkyIcon type={row.sky} size={15} />
                </div>
                <span
                  style={{
                    fontFamily: "'Inter',sans-serif",
                    fontWeight: 600,
                    fontSize: 13,
                    color: '#FFF3EC',
                    whiteSpace: 'nowrap',
                  }}
                >
                  {row.label}
                </span>
              </div>
              <div className="wthr-cell-temp">
                <TempBar temp={row.temp} />
              </div>
              <div className="wthr-cell-hum">
                <div className="wthr-metric-label">Humidity</div>
                <span
                  style={{
                    fontFamily: "'Inter',sans-serif",
                    fontWeight: 700,
                    fontSize: 14,
                    color: row.humidity > 80 ? '#FF8B3D' : 'rgba(255,243,236,0.90)',
                  }}
                >
                  {row.humidity}%
                </span>
              </div>
              <div className="wthr-cell-pres">
                <div className="wthr-metric-label">Pressure</div>
                <span
                  style={{
                    fontFamily: "'Inter',sans-serif",
                    fontWeight: 700,
                    fontSize: 14,
                    color: 'rgba(255,243,236,0.80)',
                  }}
                >
                  {row.pressure}
                  <span style={{ fontSize: 10, color: 'rgba(255,243,236,0.35)', marginLeft: 3 }}>
                    mb
                  </span>
                </span>
              </div>
              <div className="wthr-cell-wind">
                <div className="wthr-metric-label">Wind</div>
                <div style={{ display: 'flex', alignItems: 'center', gap: 4 }}>
                  <Wind size={12} color="rgba(255,243,236,0.40)" />
                  <span
                    style={{
                      fontFamily: "'Inter',sans-serif",
                      fontWeight: 700,
                      fontSize: 14,
                      color: row.wind > 4 ? '#FF8B3D' : 'rgba(255,243,236,0.90)',
                    }}
                  >
                    {row.wind}
                  </span>
                </div>
              </div>
            </motion.div>
          ))}
        </div>
        {/* Model Confidence */}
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
              {confidence !== null ? confidence.toFixed(1) : '86.0'}%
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
              animate={{ width: `${Math.max(0, Math.min(100, confidence ?? 86.0))}%` }}
              transition={{ duration: 0.9, delay: 0.2, ease: [0.22, 1, 0.36, 1] }}
              style={{ height: '100%', background: '#FF750B', borderRadius: 999 }}
            />
          </div>
        </div>
        <p
          style={{
            fontFamily: "'Inter',sans-serif",
            fontSize: 11,
            color: 'rgba(255,243,236,0.30)',
            marginTop: 16,
            textAlign: 'right',
          }}
        >
          * AI-generated forecast &mdash; may differ from real-time data.
        </p>
      </WeatherAccentCard>
    </motion.div>
  );
}
