/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
export interface OnboardingCard {
  id: string;
  image: string;
  title: string;
  description: string;
  tags: string[];
  aiEngine: string;
  accentColor: string;
  accentColorRgb: string;
}

export const ONBOARDING_MODULES: OnboardingCard[] = [
  {
    id: 'agriculture',
    image: '/onboarding-agriculture.png',
    title: 'Agriculture',
    description:
      'Autonomous crop monitoring, soil fertility analysis, and automated irrigation control systems.',
    tags: ['CROP YIELD', 'DISEASE DETECTION', 'SOIL HEALTH'],
    aiEngine: 'AI ENGINE V4.2',
    accentColor: '#3A8C2F',
    accentColorRgb: '58,140,47',
  },
  {
    id: 'aquaculture',
    image: '/onboarding-aquaculture.png',
    title: 'Aquaculture',
    description:
      'Precision water chemistry monitoring, automated feeding schedules, and stock health tracking.',
    tags: ['WATER QUALITY', 'BIO-SECURITY'],
    aiEngine: 'AI ENGINE V3.8',
    accentColor: '#83B5B5',
    accentColorRgb: '131,181,181',
  },
  {
    id: 'weather',
    image: '/onboarding-weather.png',
    title: 'Weather',
    description:
      'Hyper-local climate intelligence, predictive storm modeling, and frost risk mitigation alerts.',
    tags: ['MICRO-CLIMATE', 'RISK FORECAST'],
    aiEngine: 'AI ENGINE V5.0',
    accentColor: '#C06722',
    accentColorRgb: '192,103,34',
  },
  {
    id: 'energy',
    image: '/onboardding-energy.png',
    title: 'Energy',
    description:
      'Solar and wind yield optimization, storage efficiency management, and grid load balancing.',
    tags: ['GRID STABILITY', 'RENEWABLES'],
    aiEngine: 'AI ENGINE V3.4',
    accentColor: '#B78462',
    accentColorRgb: '183,132,98',
  },
];

/** Prediction / tools entry pages (original onboarding destinations). */
export const MODULE_ROUTES: Record<string, string> = {
  agriculture: '/models/agriculture/crop-yield',
  aquaculture: '/models/aquaculture/fish-growth',
  weather: '/models/weather/flood-probability',
  energy: '/models/energy/solar-forecast',
};

/** Themed LLM chat workspace — added alongside modules. */
export const CHAT_ROUTES: Record<string, string> = {
  agriculture: '/chat/agriculture',
  aquaculture: '/chat/aquaculture',
  weather: '/chat/weather',
  energy: '/chat/energy',
};
