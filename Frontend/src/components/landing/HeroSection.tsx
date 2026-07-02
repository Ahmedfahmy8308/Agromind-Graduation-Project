/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState, useEffect } from 'react';
import Link from 'next/link';
import { LazyMotion, domAnimation, m } from 'framer-motion';
import { ChevronDown } from 'lucide-react';
import { HERO_STATS } from '@/lib/data/nav-hero-data';
import { HERO_THEMES } from '@/lib/themes/hero-themes';
import { useHeroTheme } from '@/components/providers/HeroThemeContext';

const TRANSITION =
  'color 0.8s ease, background 0.8s ease, border-color 0.8s ease, box-shadow 0.8s ease';

/* ── Background slide ────────────────────────────────────── */
function HeroBg({ mounted, slideIndex }: { mounted: boolean; slideIndex: number }) {
  return (
    <>
      {HERO_THEMES.map((t, i) => {
        if (!mounted && i > 0) return null;
        return (
          <div
            key={t.bg}
            style={{
              position: 'absolute',
              inset: 0,
              zIndex: 0,
              display: 'block',
              opacity: i === slideIndex ? 1 : 0,
              transition: 'opacity 1.2s ease',
              willChange: 'opacity',
              backgroundImage: `url(${t.bg})`,
              backgroundSize: 'cover',
              backgroundPosition: 'center',
              backgroundRepeat: 'no-repeat',
            }}
          />
        );
      })}
    </>
  );
}

/* ── Main Section ────────────────────────────────────────── */
interface HeroSectionProps {
  isAuthenticated?: boolean;
}

export function HeroSection({ isAuthenticated = false }: HeroSectionProps) {
  const { slideIndex, theme } = useHeroTheme();
  const [mounted, setMounted] = useState(false);
  useEffect(() => {
    const id = setTimeout(() => setMounted(true), 1800);
    return () => clearTimeout(id);
  }, []);

  return (
    <section
      id="home"
      className="relative min-h-screen flex items-center justify-center overflow-hidden"
    >
      <HeroBg mounted={mounted} slideIndex={slideIndex} />
      {/* Overlays */}
      <div
        className="absolute inset-0"
        style={{ background: theme.overlay, zIndex: 1, transition: 'background 1.2s ease' }}
      />
      <div
        className="absolute inset-0 pointer-events-none"
        style={{ background: theme.glow, zIndex: 3, transition: 'background 1.2s ease' }}
      />

      <LazyMotion features={domAnimation}>
        <div className="relative z-20 max-w-5xl mx-auto px-5 md:px-10 text-center pt-24 pb-16">
          {/* Badge */}
          <m.div
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.6 }}
            className="inline-flex items-center gap-2 px-4 py-2 rounded-full mb-8"
            style={{
              background: theme.badgeBg,
              border: `1px solid ${theme.badgeBorder}`,
              transition: TRANSITION,
            }}
          >
            <span
              className="w-2 h-2 rounded-full animate-pulse"
              style={{ background: theme.primary, transition: TRANSITION }}
            />
            <span
              style={{
                fontFamily: 'Plus Jakarta Sans,sans-serif',
                fontWeight: 500,
                fontSize: 13,
                color: theme.primary,
                transition: TRANSITION,
              }}
            >
              20 AI Models · Live Platform
            </span>
          </m.div>

          {/* Headline */}
          <m.h1
            initial={{ opacity: 0, y: 30 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.7, delay: 0.15 }}
            className="mb-6"
            style={{
              fontFamily: 'Plus Jakarta Sans,sans-serif',
              fontWeight: 900,
              fontSize: 'clamp(48px,8vw,88px)',
              lineHeight: 1,
              color: '#FFFFFF',
              letterSpacing: '-0.03em',
            }}
          >
            AI Intelligence for Every Farm &amp; Pond
          </m.h1>

          {/* Sub-headline */}
          <m.p
            initial={{ opacity: 0, y: 30 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.7, delay: 0.3 }}
            className="max-w-2xl mx-auto mb-10"
            style={{
              fontFamily: 'Plus Jakarta Sans,sans-serif',
              fontWeight: 400,
              fontSize: 'clamp(16px,2vw,20px)',
              lineHeight: 1.65,
              color: 'rgba(232,240,233,0.85)',
            }}
          >
            20 specialized AI models powering smarter decisions in aquaculture, agriculture,
            weather, energy, and advisory.
          </m.p>

          {/* CTA */}
          <m.div
            initial={{ opacity: 0, y: 30 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.7, delay: 0.45 }}
            className="flex flex-col sm:flex-row items-center justify-center gap-4"
          >
            <Link
              id="hero-cta-start"
              href={isAuthenticated ? '/dashboard' : '/register'}
              className="group relative px-8 py-4 rounded-xl text-white overflow-hidden hover:-translate-y-0.5 inline-block text-center"
              style={{
                fontFamily: 'Plus Jakarta Sans,sans-serif',
                fontWeight: 600,
                fontSize: 16,
                background: theme.primaryGrad,
                boxShadow: `0 4px 24px ${theme.primaryShadow}`,
                transition: TRANSITION + ', transform 0.2s ease',
              }}
            >
              <span className="relative z-10">
                {isAuthenticated ? 'Open Dashboard' : 'Start Free Trial'}
              </span>
              <div
                aria-hidden
                className="absolute inset-0 translate-x-[-100%] group-hover:translate-x-[100%] transition-transform duration-700"
                style={{
                  background:
                    'linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent)',
                }}
              />
            </Link>
            {!isAuthenticated ? (
              <Link
                href="/login"
                className="px-8 py-4 rounded-xl text-center"
                style={{
                  fontFamily: 'Plus Jakarta Sans,sans-serif',
                  fontWeight: 600,
                  fontSize: 16,
                  color: 'rgba(232,240,233,0.95)',
                  border: '1.5px solid rgba(232,240,233,0.35)',
                  background: 'rgba(0,0,0,0.15)',
                  transition: TRANSITION + ', transform 0.2s ease',
                }}
              >
                Sign In
              </Link>
            ) : null}
          </m.div>

          {/* Stats */}
          <m.div
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.7, delay: 0.65 }}
            className="mt-16 flex flex-wrap items-center justify-center gap-8 md:gap-16"
          >
            {HERO_STATS.map((stat) => (
              <div key={stat.label} className="text-center">
                <div
                  style={{
                    fontFamily: 'JetBrains Mono,monospace',
                    fontWeight: 600,
                    fontSize: 28,
                    color: theme.statColor,
                    lineHeight: 1.2,
                    transition: TRANSITION,
                  }}
                >
                  {stat.value}
                </div>
                <div
                  style={{
                    fontFamily: 'Plus Jakarta Sans,sans-serif',
                    fontWeight: 400,
                    fontSize: 13,
                    color: '#8FA898',
                    marginTop: 4,
                  }}
                >
                  {stat.label}
                </div>
              </div>
            ))}
          </m.div>
        </div>

        {/* Scroll indicator */}
        <m.div
          aria-hidden
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          transition={{ delay: 1.2, duration: 0.6 }}
          className="absolute bottom-8 left-1/2 -translate-x-1/2 flex flex-col items-center gap-2"
          style={{ color: '#8FA898' }}
        >
          <m.div
            animate={{ y: [0, 8, 0] }}
            transition={{ repeat: Infinity, duration: 1.5, ease: 'easeInOut' }}
          >
            <ChevronDown size={20} />
          </m.div>
        </m.div>
      </LazyMotion>
    </section>
  );
}
