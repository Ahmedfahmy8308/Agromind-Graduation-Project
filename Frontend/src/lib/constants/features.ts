/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { Fish, Wheat, Cloud, Zap, Brain } from 'lucide-react';
import type { Feature } from '@/lib/types';

// ── Platform Features ─────────────────────────────────────────────────────────

export const FEATURES: Feature[] = [
  {
    icon: Fish,
    title: 'Aquaculture Intelligence',
    count: '7',
    desc: 'Real-time monitoring of water quality, fish health, and pond ecosystems with precision AI.',
    color: '#1ABFA1',
  },
  {
    icon: Wheat,
    title: 'Agriculture Intelligence',
    count: '7',
    desc: 'Crop disease detection, yield prediction, soil analysis powered by computer vision.',
    color: '#6EC84A',
  },
  {
    icon: Cloud,
    title: 'Weather & Environmental',
    count: '4',
    desc: 'Hyper-local forecasting and climate risk models for optimal farm decision-making.',
    color: '#3A8C2F',
  },
  {
    icon: Zap,
    title: 'Energy & Resource Optimization',
    count: '2',
    desc: 'Smart resource allocation and energy efficiency using reinforcement learning.',
    color: '#F5A623',
  },
  {
    icon: Brain,
    title: 'LLM Cognitive Layer',
    count: '1',
    desc: 'Multilingual AI advisors with professional prompt-engineered recommendations for every farmer.',
    color: '#6EC84A',
  },
];
