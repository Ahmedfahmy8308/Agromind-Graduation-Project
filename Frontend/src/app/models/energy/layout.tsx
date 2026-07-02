/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { Metadata } from 'next';
import EnergyPageLayout from '@/app/models/energy/_components/EnergyPageLayout';

export const metadata: Metadata = {
  title: { default: 'Energy — AgroMind', template: '%s — AgroMind' },
  description: 'AI-powered farm energy consumption analysis and solar energy forecasting.',
};

export default function EnergyLayout({ children }: { children: React.ReactNode }) {
  return <EnergyPageLayout>{children}</EnergyPageLayout>;
}
