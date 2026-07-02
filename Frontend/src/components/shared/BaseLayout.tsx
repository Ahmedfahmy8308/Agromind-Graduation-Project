/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useLayoutEffect, ReactNode } from 'react';
import Image from 'next/image';
import { Menu } from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

interface BaseLayoutProps<T extends string> {
  children: ReactNode;
  sidebar: ReactNode;
  pageBg?: string;
  userInitials?: string;
  activeSection: T;
  onMobileMenuToggle?: (open: boolean) => void;
}

export default function BaseLayout<T extends string>({
  children,
  sidebar,
  pageBg = '#0C1A10',
  userInitials = 'MS',
  activeSection,
  onMobileMenuToggle,
}: BaseLayoutProps<T>) {
  useLayoutEffect(() => {
    document.body.style.background = pageBg;
  }, [pageBg]);

  const handleMobileToggle = useCallback(
    (open: boolean) => {
      onMobileMenuToggle?.(open);
    },
    [onMobileMenuToggle],
  );

  return (
    <div
      className="base-layout-root"
      style={{
        display: 'flex',
        flexDirection: 'row',
        height: '100vh',
        width: '100%',
        overflow: 'hidden',
      }}
    >
      {/* Background mesh */}
      <div
        aria-hidden
        style={{
          position: 'fixed',
          inset: 0,
          background: pageBg,
          zIndex: 0,
          pointerEvents: 'none',
        }}
      />

      {/* Subtle noise overlay */}
      <div
        aria-hidden
        style={{
          position: 'fixed',
          inset: 0,
          opacity: 0.025,
          backgroundImage: `url("data:image/svg+xml,%3Csvg viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E")`,
          backgroundSize: '200px 200px',
          zIndex: 0,
          pointerEvents: 'none',
        }}
      />

      {/* Sidebar */}
      <div style={{ display: 'contents', position: 'relative', zIndex: 10 }}>{sidebar}</div>

      {/* Main area */}
      <main
        className="base-layout-main"
        style={{
          flex: 1,
          display: 'flex',
          flexDirection: 'column',
          height: '100%',
          overflow: 'hidden',
          position: 'relative',
          zIndex: 1,
          minWidth: 0,
        }}
      >
        {/* Mobile top bar */}
        <div className="base-layout-mobile-topbar">
          <button
            onClick={() => handleMobileToggle(true)}
            aria-label="Open navigation"
            style={{
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              width: 36,
              height: 36,
              background: 'transparent',
              border: 'none',
              cursor: 'pointer',
              color: '#FFFFFF',
              borderRadius: 8,
              flexShrink: 0,
            }}
          >
            <Menu size={22} />
          </button>

          <Image
            src="/logo.svg"
            alt="AgroMind"
            width={70}
            height={22}
            style={{ scale: '1.8', transformOrigin: 'center' }}
          />

          <div
            style={{
              width: 36,
              height: 36,
              borderRadius: '50%',
              background: 'linear-gradient(135deg,#3A8C2F,#6EC84A)',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              flexShrink: 0,
              border: '1px solid rgba(110,200,74,0.40)',
            }}
          >
            <span
              style={{
                fontFamily: "'Plus Jakarta Sans', sans-serif",
                fontWeight: 700,
                fontSize: 13,
                color: '#ffffff',
              }}
            >
              {userInitials}
            </span>
          </div>
        </div>

        {/* Scrollable content */}
        <div
          className="base-layout-scroll"
          style={{
            flex: 1,
            overflowY: 'auto',
            padding: '28px 28px 48px',
            minHeight: 0,
          }}
        >
          <AnimatePresence mode="wait">
            <motion.div
              key={activeSection}
              initial={{ opacity: 0, y: 30 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -10 }}
              transition={{ duration: 0.7, ease: [0.22, 1, 0.36, 1] }}
            >
              {children}
            </motion.div>
          </AnimatePresence>
        </div>
      </main>

      <style>{`
        .base-layout-root { height: 100dvh !important; }

        .base-layout-mobile-topbar {
          display: none;
          align-items: center;
          justify-content: space-between;
          padding: 12px 16px;
          flex-shrink: 0;
          background: #0A1F12;
          border-bottom: 1px solid rgba(110,200,74,0.12);
          position: sticky;
          top: 0;
          z-index: 5;
        }

        @media (max-width: 767px) {
          .base-layout-mobile-topbar { display: flex !important; }
          .base-layout-scroll { padding: 18px 14px 44px !important; }
          .base-layout-main { padding-top: 0 !important; }
        }

        .base-layout-scroll::-webkit-scrollbar { width: 4px; }
        .base-layout-scroll::-webkit-scrollbar-track { background: transparent; }
        .base-layout-scroll::-webkit-scrollbar-thumb {
          background: rgba(58,140,47,0.20);
          border-radius: 2px;
        }
      `}</style>
    </div>
  );
}
