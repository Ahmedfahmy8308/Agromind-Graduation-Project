/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import React from 'react';
import { Loader2, type LucideIcon } from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

export interface ModuleUITheme {
  gradient: string;
  primary: string;
  textColor: string;
  textFaded: string;
  cardBg: string;
  cardBorder: string;
  cssPrefix: string;
}

/* ── Tool Header ──────────────────────────────────────────── */
export function ModuleToolHeader({
  icon: Icon,
  title,
  highlight,
  description,
  theme,
}: {
  icon: LucideIcon;
  title: string;
  highlight: string;
  description: string;
  theme: ModuleUITheme;
}) {
  return (
    <div
      className={`${theme.cssPrefix}-tool-header`}
      style={{ padding: '28px 36px 20px', flexShrink: 0 }}
    >
      <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 4 }}>
        <div
          style={{
            width: 34,
            height: 34,
            borderRadius: 10,
            background: theme.gradient,
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            flexShrink: 0,
          }}
        >
          <Icon size={16} color="#fff" strokeWidth={2.5} />
        </div>
        <h1
          style={{
            fontFamily: "'Inter',sans-serif",
            fontWeight: 700,
            fontSize: 20,
            color: theme.textColor,
            margin: 0,
            lineHeight: 1.2,
          }}
        >
          {title} <span style={{ color: theme.primary }}>{highlight}</span>
        </h1>
      </div>
      <p
        className={`${theme.cssPrefix}-header-desc`}
        style={{
          fontFamily: "'Inter',sans-serif",
          fontSize: 13,
          color: theme.textFaded,
          margin: '0 0 0 46px',
          lineHeight: 1.55,
        }}
      >
        {description}
      </p>
    </div>
  );
}

/* ── Section Label ────────────────────────────────────────── */
export function ModuleSectionLabel({
  children,
  theme,
  marginBottom = 24,
}: {
  children: React.ReactNode;
  theme: ModuleUITheme;
  marginBottom?: number;
}) {
  return (
    <p
      style={{
        fontFamily: "'Inter',sans-serif",
        fontWeight: 600,
        fontSize: 11,
        letterSpacing: '0.7px',
        textTransform: 'uppercase',
        color: `${theme.primary}B3`,
        marginBottom,
        marginTop: 0,
      }}
    >
      {children}
    </p>
  );
}

/* ── Form Card ────────────────────────────────────────────── */
export function ModuleFormCard({
  children,
  theme,
  className,
  style,
}: {
  children: React.ReactNode;
  theme: ModuleUITheme;
  className?: string;
  style?: React.CSSProperties;
}) {
  return (
    <div
      className={`${theme.cssPrefix}-form-card${className ? ` ${className}` : ''}`}
      style={{
        background: theme.cardBg,
        border: theme.cardBorder,
        borderRadius: 20,
        padding: '32px 36px',
        backdropFilter: 'blur(20px)',
        boxShadow: '0 8px 48px rgba(0,0,0,0.35)',
        ...style,
      }}
    >
      {children}
    </div>
  );
}

/* ── Submit Button ────────────────────────────────────────── */
export function ModuleSubmitButton({
  onClick,
  loading,
  icon: Icon,
  label,
  loadingLabel = 'Loading…',
  marginTop = 32,
  theme,
}: {
  onClick: () => void;
  loading: boolean;
  icon: LucideIcon;
  label: string;
  loadingLabel?: string;
  marginTop?: number;
  theme: ModuleUITheme;
}) {
  return (
    <button
      onClick={onClick}
      disabled={loading}
      style={{
        marginTop,
        width: '100%',
        height: 52,
        background: loading ? `${theme.primary}66` : theme.gradient,
        border: 'none',
        borderRadius: 14,
        cursor: loading ? 'not-allowed' : 'pointer',
        color: '#FFFFFF',
        fontFamily: "'Inter',sans-serif",
        fontWeight: 700,
        fontSize: 16,
        letterSpacing: '0.3px',
        display: 'flex',
        alignItems: 'center',
        justifyContent: 'center',
        gap: 10,
        opacity: loading ? 0.7 : 1,
        boxShadow: loading ? 'none' : `0 4px 20px ${theme.primary}59`,
        transition: 'opacity 0.2s',
      }}
    >
      {loading ? (
        <>
          <Loader2 size={18} style={{ animation: 'spin 1s linear infinite' }} />
          {loadingLabel}
        </>
      ) : (
        <>
          <Icon size={18} />
          {label}
        </>
      )}
    </button>
  );
}

/* ── Result Card (accent bar + animated entrance) ─────────── */
export function ModuleResultCard({
  show,
  children,
  theme,
}: {
  show: boolean;
  children: React.ReactNode;
  theme: ModuleUITheme;
}) {
  return (
    <AnimatePresence>
      {show && (
        <motion.div
          initial={{ opacity: 0, y: 20, scale: 0.97 }}
          animate={{ opacity: 1, y: 0, scale: 1 }}
          exit={{ opacity: 0, y: 10 }}
          transition={{ duration: 0.45, ease: [0.22, 1, 0.36, 1] }}
          style={{ marginTop: 24 }}
        >
          <div
            style={{
              background: theme.cardBg,
              border: `1px solid ${theme.primary}40`,
              borderRadius: 20,
              overflow: 'hidden',
              backdropFilter: 'blur(20px)',
              boxShadow: '0 8px 48px rgba(0,0,0,0.3)',
            }}
          >
            <div style={{ height: 4, background: theme.gradient }} />
            <div
              className={`${theme.cssPrefix}-result-inner`}
              style={{ padding: '28px 36px 32px' }}
            >
              {children}
            </div>
          </div>
        </motion.div>
      )}
    </AnimatePresence>
  );
}

/* ── Summary Chip (label: value) ──────────────────────────── */
export function ModuleSummaryChip({
  label,
  value,
  theme,
}: {
  label: string;
  value: string;
  theme: ModuleUITheme;
}) {
  return (
    <div
      style={{
        background: `${theme.primary}0F`,
        border: `1px solid ${theme.primary}1F`,
        borderRadius: 10,
        padding: '10px 14px',
      }}
    >
      <p
        style={{
          fontFamily: "'Inter',sans-serif",
          fontSize: 10,
          fontWeight: 600,
          color: `${theme.primary}8C`,
          textTransform: 'uppercase',
          letterSpacing: '0.5px',
          margin: 0,
        }}
      >
        {label}
      </p>
      <p
        style={{
          fontFamily: "'Inter',sans-serif",
          fontSize: 13.5,
          fontWeight: 600,
          color: theme.textColor,
          marginTop: 4,
        }}
      >
        {value}
      </p>
    </div>
  );
}

/* ── Global Styles ────────────────────────────────────────── */
export function ModuleGlobalStyles({ prefix, extra = '' }: { prefix: string; extra?: string }) {
  return (
    <style>{`
      @keyframes spin { to { transform: rotate(360deg); } }
      @media (max-width: 680px) {
        .${prefix}-tool-header  { padding: 16px 16px 12px !important; }
        .${prefix}-header-desc  { margin-left: 0 !important; }
        .${prefix}-tool-content { padding: 0 10px !important; }
        .${prefix}-form-card    { padding: 18px 14px !important; border-radius: 16px !important; }
        .${prefix}-result-inner { padding: 18px 14px 20px !important; }
        .${prefix}-form-grid    { grid-template-columns: 1fr 1fr !important; gap: 16px 12px !important; }
      }
      ${extra}
    `}</style>
  );
}
