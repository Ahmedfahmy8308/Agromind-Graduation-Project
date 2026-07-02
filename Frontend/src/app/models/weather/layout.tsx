/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { Metadata } from 'next';
import WeatherPageLayout from '@/app/models/weather/_components/WeatherPageLayout';

export const metadata: Metadata = {
  title: { default: 'Weather — AgroMind', template: '%s — AgroMind' },
  description:
    'AI-powered flood probability forecasting and short-term weather prediction for smart farming.',
};

export default function WeatherLayout({ children }: { children: React.ReactNode }) {
  return <WeatherPageLayout>{children}</WeatherPageLayout>;
}
