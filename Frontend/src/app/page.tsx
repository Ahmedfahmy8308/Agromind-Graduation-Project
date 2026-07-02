/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { preload } from 'react-dom';
import dynamic from 'next/dynamic';
import { cookies } from 'next/headers';
import { Navigation } from '@/components/landing/Navigation';
import { HeroSection } from '@/components/landing/HeroSection';
import { HeroThemeProvider } from '@/components/providers/HeroThemeContext';

// All below-fold sections are dynamically imported so their JS chunks
// (and all lucide icons they reference) are excluded from the critical bundle.
const FeaturesStrip = dynamic(() =>
  import('@/components/landing/FeaturesStrip').then((m) => ({ default: m.FeaturesStrip })),
);
const ModulesSection = dynamic(() =>
  import('@/components/landing/ModulesSection').then((m) => ({ default: m.ModulesSection })),
);
const StatsSection = dynamic(() =>
  import('@/components/landing/StatsSection').then((m) => ({ default: m.StatsSection })),
);
const LLMAdvisorySection = dynamic(() =>
  import('@/components/landing/LLMAdvisorySection').then((m) => ({
    default: m.LLMAdvisorySection,
  })),
);
const HowItWorksSection = dynamic(() =>
  import('@/components/landing/HowItWorksSection').then((m) => ({ default: m.HowItWorksSection })),
);
const CTASection = dynamic(() =>
  import('@/components/landing/CTASection').then((m) => ({ default: m.CTASection })),
);
const MobileDownloadSection = dynamic(() =>
  import('@/components/landing/MobileDownloadSection').then((m) => ({
    default: m.MobileDownloadSection,
  })),
);
const Footer = dynamic(() =>
  import('@/components/landing/Footer').then((m) => ({ default: m.Footer })),
);

export default async function HomePage() {
  const cookieStore = await cookies();
  const access = cookieStore.get('access_token')?.value;
  const refresh = cookieStore.get('refresh_token')?.value;
  const isAuthenticated = Boolean((access?.length ?? 0) > 0 || (refresh?.length ?? 0) > 0);

  // Emit <link rel="preload"> for the LCP hero background into the SSR <head>.
  preload('/agromind-bg.png', { as: 'image', fetchPriority: 'high' });

  return (
    <main
      className="min-h-screen"
      style={{ fontFamily: 'Plus Jakarta Sans, sans-serif', background: '#0D2B1A' }}
    >
      <HeroThemeProvider>
        <Navigation isAuthenticated={isAuthenticated} />
        <HeroSection isAuthenticated={isAuthenticated} />
      </HeroThemeProvider>
      <FeaturesStrip />
      <ModulesSection />
      <StatsSection />
      <LLMAdvisorySection />
      <HowItWorksSection />
      <MobileDownloadSection />
      <CTASection isAuthenticated={isAuthenticated} />
      <Footer />
    </main>
  );
}
