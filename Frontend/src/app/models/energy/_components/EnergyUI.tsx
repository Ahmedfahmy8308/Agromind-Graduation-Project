/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import React from 'react';
import { type LucideIcon } from 'lucide-react';
import {
  ModuleToolHeader,
  ModuleFormCard,
  ModuleSubmitButton,
  ModuleGlobalStyles,
  type ModuleUITheme,
} from '@/components/shared/ModuleUI';
import { MODULE_UI_THEMES } from '@/lib/themes/module-themes';

const T: ModuleUITheme = MODULE_UI_THEMES.energy;

export function EnergyToolHeader(p: {
  icon: LucideIcon;
  title: string;
  highlight: string;
  description: string;
}) {
  return <ModuleToolHeader {...p} theme={T} />;
}
export function EnergyFormCard(p: { children: React.ReactNode; className?: string }) {
  return <ModuleFormCard {...p} theme={T} style={{ boxShadow: 'none' }} />;
}
export function EnergySubmitButton(p: {
  onClick: () => void;
  loading: boolean;
  icon: LucideIcon;
  label: string;
  loadingLabel?: string;
}) {
  return <ModuleSubmitButton {...p} marginTop={24} theme={T} />;
}
export function EnergyResultCard({ children }: { children: React.ReactNode }) {
  return (
    <div
      style={{
        background: T.cardBg,
        border: `1px solid rgba(188,154,126,0.35)`,
        borderRadius: 20,
        overflow: 'hidden',
        backdropFilter: 'blur(12px)',
      }}
    >
      <div style={{ height: 4, background: T.gradient }} />
      <div className="nrgy-result-inner" style={{ padding: '26px 30px 30px' }}>
        {children}
      </div>
    </div>
  );
}
export function EnergyGlobalStyles({ extra = '' }: { extra?: string }) {
  return <ModuleGlobalStyles prefix="nrgy" extra={extra} />;
}

/* ── Energy-specific components ───────────────────────────── */
export function EnergySectionTitle({ children }: { children: React.ReactNode }) {
  return (
    <p
      style={{
        fontFamily: "'Inter',sans-serif",
        fontWeight: 600,
        fontSize: 11,
        letterSpacing: '0.7px',
        textTransform: 'uppercase',
        color: '#FFFFFF',
        margin: 0,
      }}
    >
      {children}
    </p>
  );
}

export function EnergyStatCard({ label, value }: { label: string; value: string }) {
  return (
    <div
      className="flex-1"
      style={{
        minWidth: 100,
        background: 'rgba(42,24,10,0.55)',
        border: '1px solid rgba(188,154,126,0.14)',
        borderRadius: 10,
        padding: '10px 14px',
      }}
    >
      <p
        style={{
          fontFamily: "'Inter',sans-serif",
          fontSize: 10,
          fontWeight: 600,
          letterSpacing: '0.5px',
          textTransform: 'uppercase',
          color: 'rgba(188,154,126,0.6)',
          margin: 0,
        }}
      >
        {label}
      </p>
      <p
        style={{
          fontFamily: "'Inter',sans-serif",
          fontSize: 16,
          fontWeight: 700,
          color: T.textColor,
          margin: '3px 0 0',
        }}
      >
        {value}
      </p>
    </div>
  );
}

export function EnergyResultTag({ label, value }: { label: string; value: string }) {
  return (
    <div
      style={{
        background: 'rgba(42,24,10,0.6)',
        border: '1px solid rgba(188,154,126,0.16)',
        borderRadius: 8,
        padding: '6px 12px',
      }}
    >
      <span
        style={{
          fontFamily: "'Inter',sans-serif",
          fontSize: 11,
          color: 'rgba(188,154,126,0.65)',
          fontWeight: 600,
        }}
      >
        {label}:{' '}
      </span>
      <span
        style={{
          fontFamily: "'Inter',sans-serif",
          fontSize: 12,
          color: T.textColor,
          fontWeight: 500,
        }}
      >
        {value}
      </span>
    </div>
  );
}

export function EnergyCellInput({
  value,
  onChange,
  maxWidth = 92,
}: {
  value: number;
  onChange: (v: string) => void;
  maxWidth?: number;
}) {
  return (
    <input
      type="number"
      value={value}
      onChange={(e) => onChange(e.target.value)}
      className="w-full text-center outline-none rounded-md"
      style={{
        height: 30,
        maxWidth,
        background: 'rgba(42,21,5,0.14)',
        border: '1px solid rgba(67,38,13,0.22)',
        color: T.textColor,
        fontFamily: "'Inter',sans-serif",
        fontSize: 16,
        transition: 'border-color 0.15s',
      }}
      onFocus={(e) => (e.currentTarget.style.borderColor = 'rgba(188,154,126,0.5)')}
      onBlur={(e) => (e.currentTarget.style.borderColor = 'rgba(67,38,13,0.22)')}
    />
  );
}

export const NRGY_TH: React.CSSProperties = {
  fontFamily: "'Inter',sans-serif",
  fontWeight: 600,
  fontSize: 10,
  letterSpacing: '0.5px',
  textTransform: 'uppercase',
  color: 'rgba(188,154,126,0.75)',
  padding: '9px 10px',
  whiteSpace: 'nowrap',
  borderBottom: '1px solid rgba(255,255,255,0.08)',
  textAlign: 'center',
};

export function EnergyTableToggle({
  show,
  hidden,
  onShow,
  onHide,
  colSpan,
}: {
  show: boolean;
  hidden: number;
  onShow: () => void;
  onHide: () => void;
  colSpan: number;
}) {
  if (!show && hidden > 0)
    return (
      <tr>
        <td colSpan={colSpan} style={{ padding: 0 }}>
          <button
            onClick={onShow}
            className="flex items-center justify-center gap-1.5 w-full"
            style={{
              height: 36,
              background: 'rgba(42,21,5,0.28)',
              border: 'none',
              borderBottom: '1px solid rgba(188,154,126,0.08)',
              cursor: 'pointer',
              color: 'rgba(188,154,126,0.8)',
              fontFamily: "'Inter',sans-serif",
              fontSize: 12,
            }}
          >
            ▾ Show all 24 rows ({hidden} hidden)
          </button>
        </td>
      </tr>
    );
  if (show)
    return (
      <tr>
        <td colSpan={colSpan} style={{ padding: 0 }}>
          <button
            onClick={onHide}
            className="flex items-center justify-center gap-1.5 w-full"
            style={{
              height: 36,
              background: 'rgba(42,21,5,0.28)',
              border: 'none',
              borderTop: '1px solid rgba(188,154,126,0.08)',
              cursor: 'pointer',
              color: 'rgba(188,154,126,0.8)',
              fontFamily: "'Inter',sans-serif",
              fontSize: 12,
            }}
          >
            ▴ Collapse rows
          </button>
        </td>
      </tr>
    );
  return null;
}
