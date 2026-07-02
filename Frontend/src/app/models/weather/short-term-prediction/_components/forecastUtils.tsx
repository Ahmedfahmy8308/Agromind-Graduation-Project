/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
/* ── Types ──────────────────────────────────────────────── */
export interface HourRow {
  label: string;
  temp: number;
  humidity: number;
  pressure: number;
  wind: number;
  sky: 'clear' | 'cloudy' | 'rain';
}

/** 96-step synthetic series (deterministic) for the AI API input shape. */
export function buildShortTermSeriesPayload(seed: number): Record<string, number[]> {
  let s = seed >>> 0;
  const rnd = () => {
    s = (s * 1664525 + 1013904223) >>> 0;
    return s / 0xffffffff;
  };
  const len = 96;
  const pressure: number[] = [];
  const temperature: number[] = [];
  const temperature_dew_point: number[] = [];
  const relative_humidity: number[] = [];
  const wind_speed: number[] = [];
  const wind_direction: number[] = [];
  for (let i = 0; i < len; i++) {
    const t = 14 + rnd() * 12 - i * 0.04;
    const rh = Math.min(95, 52 + rnd() * 35 + i * 0.08);
    pressure.push(Math.round((1006 + rnd() * 14 + i * 0.03) * 10) / 10);
    temperature.push(Math.round(t * 10) / 10);
    temperature_dew_point.push(Math.round((t - 4 - rnd() * 3) * 10) / 10);
    relative_humidity.push(Math.round(rh * 10) / 10);
    wind_speed.push(Math.round((1.2 + rnd() * 4 + i * 0.01) * 10) / 10);
    wind_direction.push(Math.round(rnd() * 360));
  }
  return {
    pressure,
    temperature,
    temperature_dew_point,
    relative_humidity,
    wind_speed,
    wind_direction,
  };
}

/** Six-hour UI rows from a seed — used when the API fails or returns an unknown shape. */
export function generateForecast(seed: number): HourRow[] {
  const p = buildShortTermSeriesPayload(seed);
  return Array.from({ length: 6 }, (_, i) => {
    const temp = typeof p.temperature[i] === 'number' ? (p.temperature[i] as number) : 20;
    const humidity = Math.min(100, Math.round((p.relative_humidity[i] as number) ?? 50));
    const pressureVal = p.pressure[i] as number | undefined;
    const pressure = typeof pressureVal === 'number' ? Math.round(pressureVal * 10) / 10 : 1010;
    const windVal = p.wind_speed[i] as number | undefined;
    const wind = typeof windVal === 'number' ? Math.round(windVal * 10) / 10 : 2;
    const sky: HourRow['sky'] = humidity > 80 ? 'rain' : humidity > 68 ? 'cloudy' : 'clear';
    return {
      label: `+${i + 1} hour`,
      temp: Math.round(temp * 10) / 10,
      humidity,
      pressure,
      wind,
      sky,
    };
  });
}

/** Map Core/AI short-term JSON into UI rows (6 hours). */
export function hourRowsFromShortTermResult(result: unknown): HourRow[] | null {
  const root = result as Record<string, unknown> | null;
  if (!root) return null;
  const data = (root.data as Record<string, unknown> | undefined) ?? root;
  const temps = data.temperature;
  if (!Array.isArray(temps) || temps.length < 6) return null;
  const hums = Array.isArray(data.relative_humidity) ? (data.relative_humidity as number[]) : [];
  const pres = Array.isArray(data.pressure) ? (data.pressure as number[]) : [];
  const winds = Array.isArray(data.wind_speed) ? (data.wind_speed as number[]) : [];
  return Array.from({ length: 6 }, (_, i) => {
    const temp = typeof temps[i] === 'number' ? (temps[i] as number) : 0;
    const humidity = Math.min(100, Math.round(hums[i] ?? 0));
    const pressure = typeof pres[i] === 'number' ? Math.round((pres[i] as number) * 10) / 10 : 0;
    const wind = typeof winds[i] === 'number' ? Math.round((winds[i] as number) * 10) / 10 : 0;
    const sky: HourRow['sky'] = humidity > 80 ? 'rain' : humidity > 68 ? 'cloudy' : 'clear';
    return {
      label: `+${i + 1} hour`,
      temp: Math.round(temp * 10) / 10,
      humidity,
      pressure,
      wind,
      sky,
    };
  });
}

/* ── Sky Icon ───────────────────────────────────────────── */
export function SkyIcon({ type, size = 15 }: { type: HourRow['sky']; size?: number }) {
  if (type === 'clear')
    return (
      <svg width={size} height={size} viewBox="0 0 16 16" fill="none">
        <circle cx="8" cy="8" r="3" fill="#FFD580" />
        {[0, 45, 90, 135, 180, 225, 270, 315].map((deg) => (
          <line
            key={deg}
            x1="8"
            y1="2.5"
            x2="8"
            y2="1.5"
            stroke="#FFD580"
            strokeWidth="1.5"
            strokeLinecap="round"
            transform={`rotate(${deg} 8 8)`}
          />
        ))}
      </svg>
    );
  if (type === 'cloudy')
    return (
      <svg width={size} height={size} viewBox="0 0 16 16" fill="none">
        <path
          d="M2.5 10.5a2.5 2.5 0 015-.2C9 10.3 11 9 11 7a3 3 0 00-5.6-1.5A2.5 2.5 0 002.5 10.5z"
          fill="rgba(255,243,236,0.65)"
        />
      </svg>
    );
  return (
    <svg width={size} height={size} viewBox="0 0 16 16" fill="none">
      <path
        d="M2.5 8.5a2.5 2.5 0 015-.2C9 8.3 11 7 11 5a3 3 0 00-5.6-1.5A2.5 2.5 0 002.5 8.5z"
        fill="rgba(255,243,236,0.45)"
      />
      {[4, 7, 10].map((x, i) => (
        <line
          key={i}
          x1={x}
          y1="11"
          x2={x - 1}
          y2="14"
          stroke="#EDA268"
          strokeWidth="1.5"
          strokeLinecap="round"
        />
      ))}
    </svg>
  );
}

/* ── Temp Bar ───────────────────────────────────────────── */
export function TempBar({ temp }: { temp: number }) {
  const pct = Math.min(100, Math.max(0, ((temp - 5) / 35) * 100));
  const color = temp > 28 ? '#FF8B3D' : temp > 18 ? '#EDA268' : '#FFF3EC';
  return (
    <div style={{ display: 'flex', alignItems: 'center', gap: 8, justifyContent: 'flex-end' }}>
      <div
        style={{
          width: 52,
          height: 5,
          background: 'rgba(255,255,255,0.10)',
          borderRadius: 999,
          overflow: 'hidden',
        }}
      >
        <div
          style={{
            width: `${pct}%`,
            height: '100%',
            borderRadius: 999,
            background: `linear-gradient(90deg, rgba(192,103,34,0.4), ${color})`,
          }}
        />
      </div>
      <span
        style={{
          fontFamily: "'Inter',sans-serif",
          fontWeight: 700,
          fontSize: 14,
          color,
          minWidth: 48,
          textAlign: 'right',
        }}
      >
        {temp}&deg;C
      </span>
    </div>
  );
}
