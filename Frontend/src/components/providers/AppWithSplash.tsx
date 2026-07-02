/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useEffect, useState } from 'react';
import SplashScreen from '@/components/providers/SplashScreen';

export default function AppWithSplash({ children }: { children: React.ReactNode }) {
  const [showSplash, setShowSplash] = useState(true);

  useEffect(() => {
    if ('serviceWorker' in navigator) {
      navigator.serviceWorker.register('/sw.js').catch(() => {});
    }
  }, []);

  // SplashScreen is imported directly (no ssr:false) so Next.js SSR includes
  // it in the initial HTML in its default state (opacity:1, solid dark overlay).
  // This means the splash covers the page from the very first paint — no flash
  // of the Hero before the splash appears.
  // Children are always rendered (not opacity:0) so Lighthouse can record
  // FCP/LCP from the SSR-rendered HTML beneath the overlay.
  return (
    <>
      {showSplash && <SplashScreen onFinish={() => setShowSplash(false)} />}
      {children}
    </>
  );
}
