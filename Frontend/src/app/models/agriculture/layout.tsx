/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { Metadata } from 'next';
import AgriculturePageLayout from '@/app/models/agriculture/_components/AgriculturePageLayout';

export const metadata: Metadata = {
  title: { default: 'Agriculture — AgroMind', template: '%s — AgroMind' },
  description:
    'AI-powered crop recommendation, yield prediction, disease detection, fertilizer optimization, irrigation recommendation, fruit type prediction, and ripeness detection.',
};

export default function AgricultureLayout({ children }: { children: React.ReactNode }) {
  return <AgriculturePageLayout>{children}</AgriculturePageLayout>;
}
