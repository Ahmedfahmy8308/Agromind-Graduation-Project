/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import Image from 'next/image';
import { Menu } from 'lucide-react';
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';
import type { DashboardSection } from './DashboardSidebar';

interface DashboardHeaderProps {
  activeSection: DashboardSection;
  onMobileMenuOpen: () => void;
}

export default function DashboardHeader({ onMobileMenuOpen }: DashboardHeaderProps) {
  return (
    <div
      style={{
        display: 'flex',
        alignItems: 'center',
        justifyContent: 'space-between',
        padding: '12px 16px',
        background: DASHBOARD_THEME.sidebarBg,
        borderBottom: `1px solid ${DASHBOARD_THEME.sidebarBorder}`,
        flexShrink: 0,
      }}
    >
      {/* Hamburger */}
      <button
        onClick={onMobileMenuOpen}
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

      {/* Logo */}
      <Image
        src="/logo.svg"
        alt="AgroMind"
        width={70}
        height={22}
        style={{ scale: '1.8', transformOrigin: 'center' }}
      />

      {/* User avatar */}
      <div
        style={{
          width: 36,
          height: 36,
          borderRadius: '50%',
          background: 'linear-gradient(135deg,#3A8C2F,#6EC84A)',
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'center',
          border: `1px solid ${DASHBOARD_THEME.agriculture.accent}40`,
        }}
      >
        <span
          style={{
            fontFamily: "'Plus Jakarta Sans', sans-serif",
            fontWeight: 700,
            fontSize: 13,
            color: '#FFFFFF',
          }}
        >
          MS
        </span>
      </div>
    </div>
  );
}
