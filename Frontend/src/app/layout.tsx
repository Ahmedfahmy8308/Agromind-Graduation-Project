/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { Metadata, Viewport } from 'next';
import { Plus_Jakarta_Sans, DM_Sans, JetBrains_Mono, Playfair_Display } from 'next/font/google';
import AppWithSplash from '@/components/providers/AppWithSplash';
import '@/styles/globals.css';

// Self-hosted via next/font — eliminates the render-blocking Google Fonts request.
const plusJakartaSans = Plus_Jakarta_Sans({
  subsets: ['latin'],
  weight: ['400', '500', '600', '700'],
  variable: '--font-plus-jakarta-sans',
  display: 'swap',
  preload: true,
});

const dmSans = DM_Sans({
  subsets: ['latin'],
  weight: ['400', '500'],
  variable: '--font-dm-sans',
  display: 'swap',
  preload: false,
});

const jetbrainsMono = JetBrains_Mono({
  subsets: ['latin'],
  weight: ['400', '500', '600'],
  variable: '--font-jetbrains-mono',
  display: 'swap',
  preload: false,
});

const playfairDisplay = Playfair_Display({
  subsets: ['latin'],
  weight: ['400'],
  variable: '--font-playfair-display',
  display: 'swap',
  preload: false,
});

export const viewport: Viewport = {
  themeColor: '#0D2B1A',
  width: 'device-width',
  initialScale: 1,
};

export const metadata: Metadata = {
  title: 'AgroMind — AI Intelligence for Every Farm & Pond',
  description:
    '100 specialized AI models powering smarter decisions in aquaculture, agriculture, weather, energy, and advisory.',
  keywords: 'AI farming, aquaculture AI, agriculture intelligence, smart farm, AgroMind',
  authors: [
    { name: 'Ahmed Fahmy' },
    { name: 'Mohamed Samy' },
    { name: 'Mohamed Mohsen' },
    { name: 'Malak Alsyed' },
    { name: 'Marwa Eldeeb' },
  ],
  creator: 'Agromind Team',
  openGraph: {
    title: 'AgroMind — AI Intelligence for Every Farm & Pond',
    description:
      '100 specialized AI models powering smarter decisions in aquaculture, agriculture, weather, energy, and advisory.',
    type: 'website',
  },
  manifest: '/manifest.webmanifest',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html
      lang="en"
      className={`${plusJakartaSans.variable} ${dmSans.variable} ${jetbrainsMono.variable} ${playfairDisplay.variable}`}
    >
      <head>
        {/* ── Favicons ── */}
        <link rel="icon" href="/favicon.ico" sizes="any" />
        <link rel="icon" href="/favicon-16x16.png" type="image/png" sizes="16x16" />
        <link rel="icon" href="/favicon-32x32.png" type="image/png" sizes="32x32" />
        <link rel="apple-touch-icon" href="/apple-touch-icon.png" sizes="180x180" />
        <link rel="icon" href="/android-chrome-192x192.png" type="image/png" sizes="192x192" />
        <link rel="icon" href="/android-chrome-512x512.png" type="image/png" sizes="512x512" />

        {/* ── Theme ── */}
        <meta name="msapplication-TileColor" content="#0D2B1A" />
        <meta name="msapplication-TileImage" content="/android-chrome-192x192.png" />
      </head>
      <body style={{ background: '#0A1F12' }}>
        <AppWithSplash>{children}</AppWithSplash>
      </body>
    </html>
  );
}
