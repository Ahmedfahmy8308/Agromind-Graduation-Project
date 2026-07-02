/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { Fish, Wheat, Cloud, Zap, Brain, CloudRain } from 'lucide-react';
import type { Module, OnboardingModule } from '@/lib/types';

// ── Module Definitions ────────────────────────────────────────────────────────

export const MODULES: Module[] = [
  {
    id: 'aquaculture',
    icon: Fish,
    color: '#1ABFA1',
    name: 'Aquaculture Intelligence',
    description:
      "Monitor water quality, fish behavior, and pond health in real time. AgroMind's 7 specialized models detect anomalies before they become problems.",
    bullets: [
      'Real-time dissolved oxygen & pH monitoring',
      'Fish biomass estimation via computer vision',
      'Disease outbreak early-warning system',
      'Feed optimization with waste reduction',
    ],
    tags: ['CNN', 'LSTM', 'XGBoost', 'SVM'],
    image: '/model-01.png',
  },
  {
    id: 'agriculture',
    icon: Wheat,
    color: '#6EC84A',
    name: 'Agriculture Intelligence',
    description:
      "From seed to harvest, 7 AI models analyze soil, crops, pests, and yield forecasts to maximize every acre's potential.",
    bullets: [
      'Crop disease detection via satellite & drone imagery',
      'Soil health & nutrient deficiency analysis',
      'Yield prediction with multi-season learning',
      'Pest and weed identification at field scale',
    ],
    tags: ['YOLOv8', 'ResNet', 'Transformer', 'Random Forest'],
    image: '/model-02.png',
  },
  {
    id: 'weather',
    icon: Cloud,
    color: '#3A8C2F',
    name: 'Weather & Environmental',
    description:
      '4 hyper-local weather and climate models give farmers the precision forecasts needed to make timely, high-stakes decisions.',
    bullets: [
      '72-hour precision microclimate forecasting',
      'Flood & drought risk alert system',
      'Evapotranspiration & irrigation scheduling',
      'Seasonal climate anomaly detection',
    ],
    tags: ['LSTM', 'Prophet', 'GRU', 'Ensemble'],
    image: '/model-03.png',
  },
  {
    id: 'energy',
    icon: Zap,
    color: '#F5A623',
    name: 'Energy & Resource Optimization',
    description:
      '2 reinforcement learning and optimization models reduce water usage, electricity consumption, and operating costs across your entire operation.',
    bullets: [
      'Smart pump & aerator scheduling',
      'Solar and grid energy optimization',
      'Water usage efficiency analysis',
      'Operating cost reduction modeling',
    ],
    tags: ['RL', 'Linear Programming', 'MILP', 'XGBoost'],
    image: '/model-04.png',
  },
  {
    id: 'llm',
    icon: Brain,
    color: '#6EC84A',
    name: 'LLM Cognitive Layer',
    description:
      'A professional LLM router synthesizes sensor data, forecasts, and knowledge to deliver plain-language advisory — like having an expert agronomist on-call 24/7.',
    bullets: [
      'Multilingual farm advisory conversations',
      'Context-aware system prompt routing',
      'Prompt-enhanced advisory summaries',
      'Strategic planning & market insights',
    ],
    tags: ['Qwen 2.5', 'Gemini', 'LLM Router', 'System Prompting'],
    image: '/model-05.png',
  },
];

// ── Onboarding Modules ────────────────────────────────────────────────────────

export const ONBOARDING_MODULES: OnboardingModule[] = [
  {
    id: 'agriculture',
    accent: '#3A8C2F',
    accentRgb: '58,140,47',
    hoverStrip: 'linear-gradient(90deg,#3A8C2F,#6EC84A)',
    icon: Wheat,
    title: 'Agriculture',
    subtitle: 'Crop monitoring, yield prediction & soil intelligence',
    tags: ['Crop Yield', 'Disease Detection', 'Irrigation', 'Soil Analysis'],
    models: '7 AI Models Active',
  },
  {
    id: 'aquaculture',
    accent: '#1ABFA1',
    accentRgb: '26,191,161',
    hoverStrip: 'linear-gradient(90deg,#1ABFA1,#2EDAB9)',
    icon: Fish,
    title: 'Aquaculture',
    subtitle: 'Fish & shrimp health, water quality & feeding optimization',
    tags: ['Disease Detection', 'Water Quality', 'Feeding AI', 'Biomass'],
    models: '7 AI Models Active',
  },
  {
    id: 'weather',
    accent: '#4A9FD4',
    accentRgb: '74,159,212',
    hoverStrip: 'linear-gradient(90deg,#4A9FD4,#6AB8E8)',
    icon: CloudRain,
    title: 'Weather & Environment',
    subtitle: 'Climate forecasting, drought risk & environmental monitoring',
    tags: ['Rainfall', 'Drought Risk', 'Flood Alert', 'Heatwave'],
    models: '4 AI Models Active',
  },
  {
    id: 'energy',
    accent: '#F5A623',
    accentRgb: '245,166,35',
    hoverStrip: 'linear-gradient(90deg,#F5A623,#FFBF55)',
    icon: Zap,
    title: 'Energy & Resources',
    subtitle: 'Solar forecasting, smart irrigation & energy cost optimization',
    tags: ['Solar Power', 'Pump Control', 'Energy Cost', 'Smart Irrigation'],
    models: '2 AI Models Active',
  },
];
