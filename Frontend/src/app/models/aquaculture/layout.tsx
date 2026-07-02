/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { Metadata } from 'next';
import AquaculturePageLayout from '@/app/models/aquaculture/_components/AquaculturePageLayout';

export const metadata: Metadata = {
  title: { default: 'Aquaculture — AgroMind', template: '%s — AgroMind' },
  description:
    'AI-powered fish and shrimp disease detection, growth tracking, water quality forecasting, and stock estimation for smarter aquaculture operations.',
};

export default function AquacultureLayout({ children }: { children: React.ReactNode }) {
  return <AquaculturePageLayout>{children}</AquaculturePageLayout>;
}
