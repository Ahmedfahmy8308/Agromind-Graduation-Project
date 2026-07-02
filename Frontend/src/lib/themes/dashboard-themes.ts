/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Dashboard Theme — merges all 4 chat themes into one unified palette ──────

export const DASHBOARD_THEME = {
  // Sidebar background (deep agriculture green)
  sidebarBg: '#0A1F12',
  sidebarBorder: 'rgba(110,200,74,0.12)',

  // Module accent colours per domain
  agriculture: {
    accent: '#6EC84A',
    grad: 'linear-gradient(135deg,#3A8C2F 0%,#6EC84A 100%)',
    bg: 'rgba(58,140,47,0.10)',
    border: 'rgba(110,200,74,0.20)',
    shadow: 'rgba(58,140,47,0.25)',
  },
  aquaculture: {
    accent: '#7AD2D2',
    grad: 'linear-gradient(135deg,#2B7777 0%,#77CBCB 100%)',
    bg: 'rgba(43,119,119,0.10)',
    border: 'rgba(119,203,203,0.20)',
    shadow: 'rgba(43,119,119,0.25)',
  },
  weather: {
    accent: '#EDA268',
    grad: 'linear-gradient(135deg,#C06722 0%,#EDA268 100%)',
    bg: 'rgba(192,103,34,0.10)',
    border: 'rgba(237,162,104,0.20)',
    shadow: 'rgba(192,103,34,0.25)',
  },
  energy: {
    accent: '#C5A787',
    grad: 'linear-gradient(135deg,#714836 0%,#BC9A7E 100%)',
    bg: 'rgba(113,72,54,0.10)',
    border: 'rgba(188,154,126,0.20)',
    shadow: 'rgba(113,72,54,0.25)',
  },

  // Page background — dark multi-theme mesh
  pageBg:
    'radial-gradient(ellipse 65% 65% at 0% 0%, rgba(58,140,47,0.18) 0%, transparent 60%), radial-gradient(ellipse 55% 55% at 100% 0%, rgba(192,103,34,0.12) 0%, transparent 60%), radial-gradient(ellipse 50% 55% at 0% 100%, rgba(43,119,119,0.18) 0%, transparent 55%), radial-gradient(ellipse 55% 55% at 100% 100%, rgba(113,72,54,0.18) 0%, transparent 60%), #0C1A10',

  // Card surface — dark glass
  cardBg: 'rgba(255,255,255,0.05)',
  cardBorder: 'rgba(255,255,255,0.09)',
  cardShadow: '0 4px 28px rgba(0,0,0,0.32)',

  // Text
  textPrimary: '#E8F0E9',
  textSecondary: 'rgba(232,240,233,0.65)',
  textMuted: 'rgba(232,240,233,0.40)',

  // Nav item
  navItemHover: 'rgba(58,140,47,0.07)',
  navItemActive: 'rgba(58,140,47,0.13)',
  navItemActiveBorder: '#6EC84A',
} as const;

export type DashboardDomain = 'agriculture' | 'aquaculture' | 'weather' | 'energy';
