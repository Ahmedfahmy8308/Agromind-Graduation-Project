/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState, useLayoutEffect } from 'react';
import Image from 'next/image';
import { Menu, User } from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';
import { usePathname } from 'next/navigation';
import ModuleSidebar from './ModuleSidebar';
import type { NavItem, ModuleSidebarTheme } from '@/lib/types';

interface Props {
  children: React.ReactNode;
  navItems: readonly NavItem[];
  theme: ModuleSidebarTheme;
  defaultRoute: string;
  layoutBg: string;
  mainBg?: string;
  mainBorder?: string;
  className?: string;
  homeResetBg?: string;
  radialGradients?: string;
}

const moduleCSS = (n: string) => `
  .${n}-layout-root { height: 100vh; }
  @media (max-width: 1023px) {
    .${n}-tool-header  { padding: 22px 24px 16px !important; }
    .${n}-tool-content { padding: 0 20px !important; }
    .${n}-form-card    { padding: 26px 24px !important; }
  }
  @media (max-width: 767px) {
    .${n}-layout-root   { height: 100dvh !important; }
    .${n}-mobile-header { display: flex !important; }
    .${n}-tool-header   { padding: 16px 16px 12px !important; }
    .${n}-header-desc   { margin-left: 0 !important; }
    .${n}-tool-content  { padding: 0 12px !important; }
    .${n}-form-card     { padding: 18px 14px !important; border-radius: 16px !important; }
    .${n}-result-inner  { padding: 18px 14px 22px !important; }
    .${n}-form-grid     { grid-template-columns: 1fr 1fr !important; gap: 12px 10px !important; }
    .${n}-form-grid > * { min-width: 0; }
    .${n}-yield-num     { font-size: 38px !important; letter-spacing: -0.5px !important; }
    .${n}-crop-name     { font-size: 28px !important; letter-spacing: 0 !important; }
    .${n}-fert-name     { font-size: 24px !important; letter-spacing: 0 !important; }
    .${n}-result-grid   { grid-template-columns: 1fr 1fr !important; }
    .${n}-scroll        { padding-bottom: env(safe-area-inset-bottom, 16px); }
  }
`;

export default function ModulePageLayout({
  children,
  navItems,
  theme,
  defaultRoute,
  layoutBg,
  mainBg,
  mainBorder,
  className = 'module',
  homeResetBg,
  radialGradients,
}: Props) {
  const [collapsed, setCollapsed] = useState(false);
  const [mobileOpen, setMobileOpen] = useState(false);
  const pathname = usePathname();

  useLayoutEffect(() => {
    document.body.style.background = layoutBg;
  }, [layoutBg]);

  return (
    <div
      className={`${className}-layout-root`}
      style={{
        display: 'flex',
        flexDirection: 'row',
        height: '100vh',
        width: '100%',
        overflow: 'hidden',
        background: mainBg ? '#F8FAF8' : undefined,
      }}
    >
      {/* Background gradients */}
      {!mainBg && radialGradients && (
        <>
          <div
            aria-hidden
            style={{
              position: 'fixed',
              inset: 0,
              background: radialGradients,
              zIndex: 0,
              pointerEvents: 'none',
            }}
          />
          <div
            aria-hidden
            style={{
              position: 'fixed',
              inset: 0,
              opacity: 0.022,
              backgroundImage: `url("data:image/svg+xml,%3Csvg viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.85' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E")`,
              backgroundSize: '200px 200px',
              zIndex: 0,
              pointerEvents: 'none',
            }}
          />
        </>
      )}

      {/* Sidebar */}
      <div style={{ display: 'contents', position: 'relative', zIndex: 10 }}>
        <ModuleSidebar
          collapsed={collapsed}
          onToggleCollapse={() => setCollapsed((c) => !c)}
          mobileOpen={mobileOpen}
          onMobileClose={() => setMobileOpen(false)}
          navItems={navItems}
          theme={theme}
          defaultRoute={defaultRoute}
          homeResetBg={homeResetBg}
          className={className}
        />
      </div>

      {/* Main area */}
      <main
        className={`${className}-main`}
        style={{
          flex: 1,
          display: 'flex',
          flexDirection: 'column',
          height: '100%',
          overflow: 'hidden',
          position: 'relative',
          zIndex: 1,
          minWidth: 0,
          background: mainBg,
          borderLeft: mainBorder ? `1px solid ${mainBorder}` : undefined,
        }}
      >
        {/* Mobile top bar */}
        <div
          className={`${className}-mobile-header`}
          style={{
            display: 'none',
            alignItems: 'center',
            justifyContent: 'space-between',
            padding: '12px 16px',
            background: theme.bg,
            borderBottom: `1px solid ${theme.border}`,
            flexShrink: 0,
            position: 'sticky',
            top: 0,
            zIndex: 5,
          }}
        >
          <button
            onClick={() => setMobileOpen(true)}
            aria-label="Open menu"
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
              background: 'rgba(255,255,255,0.1)',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              border: `1px solid ${theme.accent}40`,
            }}
          >
            <User size={17} color="#FFFFFF" />
          </div>
        </div>

        {/* Content */}
        <div
          className={`${className}-scroll`}
          style={{ flex: 1, overflowY: 'auto', overflowX: 'hidden' }}
        >
          <AnimatePresence mode="wait">
            <motion.div
              key={pathname}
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

      <style>{moduleCSS(className)}</style>
    </div>
  );
}
