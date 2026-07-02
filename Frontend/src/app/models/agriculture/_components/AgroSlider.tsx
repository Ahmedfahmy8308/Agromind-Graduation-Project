/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

interface AgroSliderProps {
  label: string;
  value: number;
  min: number;
  max: number;
  step: number;
  unit: string;
  onChange: (v: number) => void;
}

export function AgroSlider({ label, value, min, max, step, unit, onChange }: AgroSliderProps) {
  const pct = ((value - min) / (max - min)) * 100;
  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <label
          style={{
            fontFamily: "'Inter',sans-serif",
            fontWeight: 500,
            fontSize: 13,
            color: 'rgba(255,255,255,0.82)',
          }}
        >
          {label}
        </label>
        <span
          style={{
            fontFamily: "'Inter',sans-serif",
            fontWeight: 700,
            fontSize: 14,
            color: '#6EC84A',
            background: 'rgba(110,200,74,0.1)',
            border: '1px solid rgba(110,200,74,0.2)',
            borderRadius: 8,
            padding: '2px 10px',
          }}
        >
          {value.toFixed(step < 1 ? 1 : 0)} {unit}
        </span>
      </div>
      <div style={{ position: 'relative', height: 40, display: 'flex', alignItems: 'center' }}>
        <div
          style={{
            position: 'absolute',
            left: 0,
            right: 0,
            height: 6,
            background: 'rgba(255,255,255,0.08)',
            borderRadius: 999,
            overflow: 'hidden',
          }}
        >
          <div
            style={{
              width: `${pct}%`,
              height: '100%',
              background: 'linear-gradient(90deg, #3A8C2F, #6EC84A)',
              borderRadius: 999,
              transition: 'width 0.1s',
            }}
          />
        </div>
        <input
          type="range"
          min={min}
          max={max}
          step={step}
          value={value}
          onChange={(e) => onChange(+e.target.value)}
          style={{
            position: 'absolute',
            left: 0,
            right: 0,
            width: '100%',
            height: 6,
            opacity: 0,
            cursor: 'pointer',
            margin: 0,
          }}
        />
      </div>
      <div style={{ display: 'flex', justifyContent: 'space-between' }}>
        <span
          style={{
            fontSize: 10,
            color: 'rgba(224,232,232,0.28)',
            fontFamily: "'Inter',sans-serif",
          }}
        >
          {min} {unit}
        </span>
        <span
          style={{
            fontSize: 10,
            color: 'rgba(224,232,232,0.28)',
            fontFamily: "'Inter',sans-serif",
          }}
        >
          {max} {unit}
        </span>
      </div>
    </div>
  );
}
