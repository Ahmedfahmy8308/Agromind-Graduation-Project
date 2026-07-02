/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import Image from 'next/image';
import Link from 'next/link';
import { useState, useLayoutEffect, useEffect } from 'react';
import { motion } from 'framer-motion';
import {
  ModuleCard,
  FullDashboardButton,
  ONBOARDING_MODULES,
} from '@/app/(auth)/_components/OnboardingCards';
import { getCurrentUser } from '@/lib/api/Auth';

export default function OnboardingPage() {
  /** Always start empty so SSR + first client paint match (no sessionStorage in initializer). */
  const [userName, setUserName] = useState('');

  useLayoutEffect(() => {
    document.body.style.background = '#03160A';
  }, []);

  useEffect(() => {
    let cancelled = false;
    const stored = sessionStorage.getItem('agromind_name');
    if (stored) {
      const first = stored.split(' ')[0]?.trim();
      // eslint-disable-next-line react-hooks/set-state-in-effect
      if (first) setUserName(first);
    }
    getCurrentUser()
      .then((u) => {
        if (cancelled || !u.firstName?.trim()) return;
        setUserName(u.firstName.trim());
        sessionStorage.setItem('agromind_name', `${u.firstName} ${u.lastName}`);
      })
      .catch(() => {});
    return () => {
      cancelled = true;
    };
  }, []);

  return (
    <div
      style={{
        position: 'relative',
        width: '100%',
        minHeight: '100vh',
        background: '#03160A',
        overflow: 'hidden',
      }}
    >
      {/* Background */}
      <div aria-hidden style={{ position: 'fixed', inset: 0, zIndex: 0 }}>
        <Image
          src="/onboarding-bg.png"
          alt=""
          fill
          priority
          sizes="100vw"
          style={{ objectFit: 'cover', objectPosition: 'center top', opacity: 0.55 }}
        />
      </div>

      {/* Content */}
      <div
        className="ob-main-content"
        style={{
          position: 'relative',
          zIndex: 2,
          display: 'flex',
          flexDirection: 'column',
          alignItems: 'center',
          justifyContent: 'center',
          minHeight: '100vh',
          boxSizing: 'border-box',
          padding: 'clamp(24px,5vw,60px) clamp(16px,4vw,40px)',
        }}
      >
        {/* Logo */}
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.6 }}
          style={{ marginBottom: 'clamp(-8px,-1vw,-22px)' }}
        >
          <Link
            href="/"
            style={{
              display: 'flex',
              justifyContent: 'center',
              alignItems: 'center',
              textDecoration: 'none',
            }}
          >
            <Image src="/logo.svg" alt="AgroMind" width={160} height={128} />
          </Link>
        </motion.div>

        {/* Welcome heading */}
        <div
          style={{
            display: 'flex',
            flexDirection: 'column',
            alignItems: 'center',
            paddingBottom: 'clamp(20px,4vw,60px)',
            width: '100%',
            maxWidth: 768,
            gap: 'clamp(8px,2vw,20px)',
          }}
        >
          <motion.h1
            initial={{ opacity: 0, y: 30 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.7, delay: 0.15 }}
            style={{
              margin: 0,
              fontFamily: "'Playfair Display',serif",
              fontWeight: 400,
              fontSize: 'clamp(28px,5.5vw,72px)',
              lineHeight: '1.1',
              textAlign: 'center',
              color: '#FFFFFF',
            }}
          >
            Welcome, {userName || 'farmer'}
          </motion.h1>
          <motion.p
            initial={{ opacity: 0, y: 30 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.7, delay: 0.3 }}
            style={{
              margin: 0,
              fontFamily: "'DM Sans',sans-serif",
              fontWeight: 500,
              fontSize: 'clamp(12px,2vw,18px)',
              lineHeight: '1.5',
              textAlign: 'center',
              letterSpacing: '0.5px',
              color: 'rgba(255,255,255,0.5)',
            }}
          >
            System operational. Select a command module to begin.
          </motion.p>
        </div>

        {/* Cards grid */}
        <div
          className="onboarding-grid"
          style={{
            display: 'grid',
            gridTemplateColumns: 'repeat(2,1fr)',
            gap: 'clamp(10px,2vw,40px)',
            width: '100%',
            maxWidth: 1060,
          }}
        >
          {ONBOARDING_MODULES.map((card, i) => (
            <ModuleCard key={card.id} card={card} index={i} />
          ))}
        </div>

        <FullDashboardButton />
      </div>

      <style>{`
        @media (max-width: 480px) {
          .ob-card-desc    { display: none !important; }
          .ob-card-tags    { display: none !important; }
          .ob-card-title   { font-size: 18px !important; line-height: 24px !important; margin-bottom: 6px !important; }
          .ob-card-content { padding: 12px !important; }
          .ob-card-img     { padding-bottom: 12px !important; }
          .ob-card-footer  { margin-top: 8px !important; }
          .ob-card-engine  { font-size: 8px !important; }
          .ob-arrow-svg    { width: 28px !important; height: 14px !important; }
          .ob-btn-wrap     { padding-top: 20px !important; padding-bottom: 28px !important; }
          .ob-btn-outer    { width: 100% !important; max-width: 300px !important; }
        }
        @media (max-width: 360px) {
          .ob-card-content { padding: 10px !important; }
          .ob-card-title   { font-size: 15px !important; }
        }
      `}</style>
    </div>
  );
}
