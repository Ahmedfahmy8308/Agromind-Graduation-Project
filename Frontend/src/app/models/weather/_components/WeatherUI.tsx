/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import React from 'react';
import { motion } from 'framer-motion';
import { type LucideIcon } from 'lucide-react';
import {
  ModuleToolHeader,
  ModuleFormCard,
  ModuleSubmitButton,
  ModuleGlobalStyles,
  type ModuleUITheme,
} from '@/components/shared/ModuleUI';
import { MODULE_UI_THEMES } from '@/lib/themes/module-themes';

const T: ModuleUITheme = MODULE_UI_THEMES.weather;

export function WeatherToolHeader(p: {
  icon: LucideIcon;
  title: string;
  highlight: string;
  description: string;
}) {
  return <ModuleToolHeader {...p} theme={T} />;
}
export function WeatherFormCard(p: {
  children: React.ReactNode;
  className?: string;
  style?: React.CSSProperties;
}) {
  return <ModuleFormCard {...p} theme={T} style={{ boxShadow: 'none', ...p.style }} />;
}
export function WeatherAccentCard({
  children,
  innerClassName,
  innerStyle,
}: {
  children: React.ReactNode;
  innerClassName?: string;
  innerStyle?: React.CSSProperties;
}) {
  return (
    <div
      className="wthr-form-card"
      style={{
        background: T.cardBg,
        border: T.cardBorder,
        borderRadius: 20,
        overflow: 'hidden',
        backdropFilter: 'blur(12px)',
      }}
    >
      <div style={{ height: 4, background: T.gradient }} />
      <div className={innerClassName} style={{ padding: '28px 36px 32px', ...innerStyle }}>
        {children}
      </div>
    </div>
  );
}
export function WeatherSectionLabel({ children }: { children: React.ReactNode }) {
  return (
    <p
      style={{
        fontFamily: "'Inter',sans-serif",
        fontWeight: 600,
        fontSize: 11,
        letterSpacing: '0.7px',
        textTransform: 'uppercase',
        color: '#FFFFFF',
        marginBottom: 20,
        marginTop: 0,
      }}
    >
      {children}
    </p>
  );
}
export function WeatherSubmitButton(p: {
  onClick: () => void;
  loading: boolean;
  icon: LucideIcon;
  label: string;
  loadingLabel?: string;
  style?: React.CSSProperties;
}) {
  return <ModuleSubmitButton {...p} marginTop={36} theme={T} />;
}
export function WeatherGlobalStyles({ extra = '' }: { extra?: string }) {
  return (
    <ModuleGlobalStyles
      prefix="wthr"
      extra={`@keyframes pulse { 0%, 100% { opacity: 1; } 50% { opacity: 0.4; } } ${extra}`}
    />
  );
}

/* ── Weather-specific components ──────────────────────────── */
export function WeatherScoreBadge({ dotColor, label }: { dotColor: string; label: string }) {
  return (
    <div
      style={{
        display: 'inline-flex',
        alignItems: 'center',
        gap: 8,
        background: 'rgba(255,255,255,0.14)',
        border: '1px solid rgba(255,255,255,0.30)',
        borderRadius: 999,
        padding: '8px 20px',
      }}
    >
      <span
        style={{
          width: 8,
          height: 8,
          borderRadius: '50%',
          background: dotColor,
          display: 'inline-block',
          animation: 'pulse 2s ease-in-out infinite',
          flexShrink: 0,
        }}
      />
      <span
        style={{
          fontFamily: "'Inter',sans-serif",
          fontWeight: 700,
          fontSize: 13,
          color: '#FFFFFF',
        }}
      >
        {label}
      </span>
    </div>
  );
}

export function WeatherProgressBar({
  pct,
  gradient,
  ticks,
}: {
  pct: number;
  gradient: string;
  ticks: string[];
}) {
  return (
    <div style={{ marginBottom: 20 }}>
      <div
        style={{
          height: 10,
          background: 'rgba(255,255,255,0.15)',
          borderRadius: 999,
          overflow: 'hidden',
        }}
      >
        <motion.div
          initial={{ width: 0 }}
          animate={{ width: `${Math.min(100, Math.max(0, pct))}%` }}
          transition={{ duration: 0.9, ease: [0.22, 1, 0.36, 1], delay: 0.15 }}
          style={{ height: '100%', borderRadius: 999, background: gradient }}
        />
      </div>
      <div style={{ display: 'flex', justifyContent: 'space-between', marginTop: 6 }}>
        {ticks.map((t) => (
          <span
            key={t}
            style={{
              fontFamily: "'Inter',sans-serif",
              fontSize: 10,
              color: 'rgba(255,255,255,0.28)',
            }}
          >
            {t}
          </span>
        ))}
      </div>
    </div>
  );
}

export function WeatherResultDesc({ children }: { children: React.ReactNode }) {
  return (
    <p
      style={{
        fontFamily: "'Inter',sans-serif",
        fontSize: 14,
        color: 'rgba(255,243,236,0.75)',
        margin: 0,
        lineHeight: 1.65,
        background: 'rgba(255,255,255,0.05)',
        border: '1px solid rgba(255,255,255,0.08)',
        borderRadius: 12,
        padding: '14px 18px',
      }}
    >
      {children}
    </p>
  );
}

export function WeatherScoreRow({
  icon: Icon,
  label,
  value,
  unit,
}: {
  icon: LucideIcon;
  label: string;
  value: string;
  unit: string;
}) {
  return (
    <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
      <div
        style={{
          width: 48,
          height: 48,
          borderRadius: 14,
          background: 'rgba(255,255,255,0.12)',
          border: '1px solid rgba(255,255,255,0.25)',
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'center',
        }}
      >
        <Icon size={22} color="#FFFFFF" />
      </div>
      <div>
        <p
          style={{
            fontFamily: "'Inter',sans-serif",
            fontWeight: 600,
            fontSize: 11,
            letterSpacing: '0.7px',
            textTransform: 'uppercase',
            color: 'rgba(255,255,255,0.60)',
            margin: '0 0 2px',
          }}
        >
          {label}
        </p>
        <p
          style={{
            fontFamily: "'Inter',sans-serif",
            fontWeight: 800,
            fontSize: 42,
            color: '#FFFFFF',
            margin: 0,
            lineHeight: 1,
            letterSpacing: '-1px',
          }}
        >
          {value}
          <span
            style={{
              fontSize: 18,
              fontWeight: 500,
              color: 'rgba(255,255,255,0.50)',
              marginLeft: 4,
            }}
          >
            {unit}
          </span>
        </p>
      </div>
    </div>
  );
}
