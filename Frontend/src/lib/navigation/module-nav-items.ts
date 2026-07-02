/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import {
  MessageSquare,
  TrendingUp,
  ScanSearch,
  Sprout,
  FlaskConical,
  Droplets,
  Apple,
  Fish,
  Shrimp,
  Sun,
  Factory,
  Waves,
  Clock,
  Leaf,
  BatteryCharging,
  CloudRain,
  MapPin,
} from 'lucide-react';
import type { NavItem } from '@/lib/types';

export const AGRICULTURE_NAV_ITEMS: readonly NavItem[] = [
  {
    id: 'chat',
    icon: MessageSquare,
    label: 'AI Chat',
    href: '/chat/agriculture',
  },
  {
    id: 'crop-yield',
    icon: TrendingUp,
    label: 'Crop Yield Prediction',
    href: '/models/agriculture/crop-yield',
  },
  {
    id: 'disease-detection',
    icon: ScanSearch,
    label: 'Disease Detection',
    href: '/models/agriculture/disease-detection',
  },
  {
    id: 'crop-recommendation',
    icon: Sprout,
    label: 'Crop Recommendation',
    href: '/models/agriculture/crop-recommendation',
  },
  {
    id: 'fertilizer',
    icon: FlaskConical,
    label: 'Fertilizer Optimizer',
    href: '/models/agriculture/fertilizer',
  },
  {
    id: 'irrigation-type',
    icon: Droplets,
    label: 'Irrigation Type Recommendation',
    href: '/models/agriculture/irrigation-type',
  },
  {
    id: 'fruits-type',
    icon: Apple,
    label: 'Fruits Type Prediction',
    href: '/models/agriculture/fruits-type',
  },
  {
    id: 'fruits-ripeness',
    icon: ScanSearch,
    label: 'Fruits Ripeness Detection',
    href: '/models/agriculture/fruits-ripeness',
  },
] as const;

export const AQUACULTURE_NAV_ITEMS: readonly NavItem[] = [
  {
    id: 'chat',
    icon: MessageSquare,
    label: 'AI Chat',
    href: '/chat/aquaculture',
  },
  {
    id: 'fish-growth',
    icon: TrendingUp,
    label: 'Fish Growth Prediction',
    href: '/models/aquaculture/fish-growth',
  },
  {
    id: 'water-quality',
    icon: Droplets,
    label: 'Water Quality Prediction',
    href: '/models/aquaculture/water-quality',
  },
  {
    id: 'fish-disease',
    icon: ScanSearch,
    label: 'Fish Disease Detection',
    href: '/models/aquaculture/fish-disease',
  },
  {
    id: 'fish-type',
    icon: Fish,
    label: 'Fish Type Prediction',
    href: '/models/aquaculture/fish-type',
  },
  {
    id: 'shrimp-disease',
    icon: Shrimp,
    label: 'Shrimp Disease Detection',
    href: '/models/aquaculture/shrimp-disease',
  },
  {
    id: 'fish-stock-elimination',
    icon: Fish,
    label: 'Fish Stock Estimation',
    href: '/models/aquaculture/fish-stock-elimination',
  },
  {
    id: 'shrimp-stock-elimination',
    icon: Shrimp,
    label: 'Shrimp Stock Estimation',
    href: '/models/aquaculture/shrimp-stock-elimination',
  },
] as const;

export const ENERGY_NAV_ITEMS: readonly NavItem[] = [
  {
    id: 'chat',
    icon: MessageSquare,
    label: 'AI Chat',
    href: '/chat/energy',
  },
  {
    id: 'solar-forecast',
    icon: Sun,
    label: 'Solar Forecast',
    href: '/models/energy/solar-forecast',
  },
  {
    id: 'consumption',
    icon: Factory,
    label: 'Farm Consumption',
    href: '/models/energy/consumption',
  },
] as const;

export const WEATHER_NAV_ITEMS: readonly NavItem[] = [
  {
    id: 'chat',
    icon: MessageSquare,
    label: 'AI Chat',
    href: '/chat/weather',
  },
  {
    id: 'flood-probability',
    icon: Waves,
    label: 'Flood Probability',
    href: '/models/weather/flood-probability',
  },
  {
    id: 'short-term-prediction',
    icon: Clock,
    label: 'Short-Term Prediction',
    href: '/models/weather/short-term-prediction',
  },
  {
    id: 'rainfall-intensity',
    icon: CloudRain,
    label: 'Rainfall Intensity',
    href: '/models/weather/rainfall-intensity',
  },
  {
    id: 'drought-risk-index',
    icon: MapPin,
    label: 'Drought Risk Index',
    href: '/models/weather/drought-risk-index',
  },
] as const;

// Sidebar theme configs
export const SIDEBAR_THEMES = {
  agriculture: {
    bg: '#0A1F12',
    accent: '#6EC84A',
    gradient: 'linear-gradient(135deg, #3A8C2F 0%, #6EC84A 100%)',
    activeBg: 'rgba(110,200,74,0.14)',
    border: 'rgba(110,200,74,0.10)',
    icon: Leaf,
    label: 'Agriculture Tools',
  },
  aquaculture: {
    bg: '#02161F',
    accent: '#7AD2D2',
    gradient: 'linear-gradient(135deg, #2B7777 0%, #77CBCB 100%)',
    activeBg: 'rgba(122,210,210,0.13)',
    border: 'rgba(122,210,210,0.10)',
    icon: Fish,
    label: 'Aquaculture Tools',
  },
  energy: {
    bg: '#714836',
    accent: '#BC9A7E',
    gradient: 'linear-gradient(135deg, #543419 0%, #98775C 70%, #BC9A7E 100%)',
    activeBg: 'rgba(0,0,0,0.15)',
    border: 'rgba(188,154,126,0.18)',
    logoutAccent: 'rgba(0,0,0,0.35)',
    icon: BatteryCharging,
    label: 'Energy Tools',
  },
  weather: {
    bg: '#A84E09',
    accent: '#FF750B',
    gradient: 'linear-gradient(135deg, #C06722 0%, #EDA268 100%)',
    activeBg: 'rgba(0,0,0,0.15)',
    border: 'rgba(255,117,11,0.18)',
    icon: CloudRain,
    label: 'Weather Tools',
  },
} as const;
