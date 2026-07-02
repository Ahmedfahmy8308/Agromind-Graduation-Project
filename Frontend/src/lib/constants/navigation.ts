/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { NavLink, Stat } from '@/lib/types';

// ── Main Navigation ───────────────────────────────────────────────────────────

export const NAV_LINKS: NavLink[] = [
  { label: 'Home', href: '#home' },
  { label: 'Features', href: '#features' },
  { label: 'Modules', href: '#modules' },
  { label: 'AI Advisor', href: '#ai-advisor' },
  { label: 'How It Works', href: '#how-it-works' },
  { label: 'Downloads', href: '#downloads' },
];

// ── Hero Statistics ───────────────────────────────────────────────────────────

export const HERO_STATS: Stat[] = [
  { value: '20', label: 'AI Models' },
  { value: '5', label: 'Smart Modules' },
  { value: '500+', label: 'Active Farms' },
  { value: '99.7%', label: 'Uptime SLA' },
];

// ── Footer Links ──────────────────────────────────────────────────────────────

export const QUICK_LINKS = ['Home', 'Features', 'Modules', 'Downloads', 'Pricing', 'About', 'Blog'];

export const MODULE_LINKS = [
  'Aquaculture Intelligence',
  'Agriculture Intelligence',
  'Weather & Environmental',
  'Energy Optimization',
  'LLM Advisory',
];

export const LEGAL_LINKS = ['Privacy Policy', 'Terms of Service', 'Cookie Policy'];
