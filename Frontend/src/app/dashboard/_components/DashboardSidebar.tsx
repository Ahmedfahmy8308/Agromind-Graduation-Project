/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useRouter } from 'next/navigation';
import Image from 'next/image';
import { motion } from 'framer-motion';
import {
  LayoutDashboard,
  BarChart3,
  User,
  ChevronLeft,
  ChevronRight,
  LayoutGrid,
  LogOut,
  Wheat,
  Fish,
  Cloud,
  Zap,
} from 'lucide-react';
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';
import { SidebarShell } from '@/components/shared/SidebarShell';

export type DashboardSection = 'overview' | 'analytics' | 'profile';

interface Props {
  activeSection: DashboardSection;
  onSectionChange: (s: DashboardSection) => void;
  collapsed: boolean;
  onToggleCollapse: () => void;
  mobileOpen: boolean;
  onMobileClose: () => void;
}

const NAV_ITEMS = [
  { id: 'overview' as DashboardSection, icon: LayoutDashboard, label: 'Overview' },
  { id: 'analytics' as DashboardSection, icon: BarChart3, label: 'Analytics' },
  { id: 'profile' as DashboardSection, icon: User, label: 'Profile & Settings' },
];

const MODULE_LINKS = [
  {
    id: 'agro',
    icon: Wheat,
    label: 'Agriculture AI',
    accent: '#6EC84A',
    href: '/models/agriculture/crop-yield',
  },
  {
    id: 'aqua',
    icon: Fish,
    label: 'Aquaculture AI',
    accent: '#7AD2D2',
    href: '/models/aquaculture/fish-growth',
  },
  {
    id: 'wthr',
    icon: Cloud,
    label: 'Weather AI',
    accent: '#FF750B',
    href: '/models/weather/flood-probability',
  },
  {
    id: 'nrgy',
    icon: Zap,
    label: 'Energy AI',
    accent: '#BC9A7E',
    href: '/models/energy/solar-forecast',
  },
];

function Inner({
  activeSection,
  onSectionChange,
  collapsed,
  onToggleCollapse,
}: Omit<Props, 'mobileOpen' | 'onMobileClose'>) {
  const router = useRouter();
  return (
    <div style={{ display: 'flex', flexDirection: 'column', height: '100%', overflow: 'hidden' }}>
      {/* Header */}
      <div
        style={{
          display: 'flex',
          alignItems: 'center',
          justifyContent: collapsed ? 'center' : 'space-between',
          padding: collapsed ? '20px 0' : '20px 24px',
          minHeight: 72,
          flexShrink: 0,
        }}
      >
        {!collapsed && (
          <Image
            src="/logo.svg"
            alt="AgroMind"
            width={70}
            height={22}
            style={{ scale: '2.1', transformOrigin: 'left center' }}
          />
        )}
        <button
          onClick={onToggleCollapse}
          aria-label={collapsed ? 'Expand' : 'Collapse'}
          className={`dash-sidebar-collapse-btn dash-sidebar-collapse-btn--desktop`}
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            width: 28,
            height: 28,
            borderRadius: 8,
            background: 'rgba(255,255,255,0.08)',
            border: 'none',
            cursor: 'pointer',
            color: '#FFFFFF',
            flexShrink: 0,
          }}
        >
          {collapsed ? <ChevronRight size={14} /> : <ChevronLeft size={14} />}
        </button>
      </div>

      {/* Main Nav */}
      <nav
        style={{
          padding: collapsed ? '0 12px' : '0 16px',
          flexShrink: 0,
          display: 'flex',
          flexDirection: 'column',
          gap: 4,
        }}
      >
        {!collapsed && (
          <p
            style={{
              fontFamily: "'Inter', sans-serif",
              fontWeight: 600,
              fontSize: 10,
              letterSpacing: '0.7px',
              textTransform: 'uppercase',
              color: 'rgba(255,255,255,0.35)',
              padding: '0 8px',
              margin: '0 0 8px',
            }}
          >
            Menu
          </p>
        )}
        {NAV_ITEMS.map(({ id, icon: Icon, label }) => {
          const active = activeSection === id;
          return (
            <motion.button
              key={id}
              onClick={() => onSectionChange(id)}
              whileTap={{ scale: 0.97 }}
              style={{
                display: 'flex',
                alignItems: 'center',
                justifyContent: collapsed ? 'center' : 'flex-start',
                gap: 12,
                width: '100%',
                height: 44,
                background: active ? 'rgba(110,200,74,0.14)' : 'transparent',
                border: 'none',
                borderRadius: 12,
                cursor: 'pointer',
                color: active ? '#6EC84A' : 'rgba(255,255,255,0.7)',
                padding: collapsed ? 0 : '0 12px',
                boxSizing: 'border-box',
                position: 'relative',
                transition: 'background 0.18s, color 0.18s',
              }}
            >
              <motion.div
                animate={{ opacity: active ? 1 : 0, scaleY: active ? 1 : 0 }}
                transition={{ duration: 0.18 }}
                style={{
                  position: 'absolute',
                  left: 0,
                  top: 'calc(50% - 10px)',
                  width: 3,
                  height: 20,
                  borderRadius: '0 3px 3px 0',
                  background: '#6EC84A',
                  transformOrigin: 'center',
                }}
              />
              <Icon size={16} />
              {!collapsed && (
                <span
                  style={{
                    fontFamily: "'Inter', sans-serif",
                    fontWeight: active ? 600 : 500,
                    fontSize: 14,
                  }}
                >
                  {label}
                </span>
              )}
            </motion.button>
          );
        })}
      </nav>

      {/* Module Links */}
      {!collapsed && (
        <div style={{ padding: '24px 16px 0', flexShrink: 0 }}>
          <p
            style={{
              fontFamily: "'Inter', sans-serif",
              fontWeight: 600,
              fontSize: 10,
              letterSpacing: '0.7px',
              textTransform: 'uppercase',
              color: 'rgba(255,255,255,0.35)',
              padding: '0 8px',
              marginBottom: 8,
            }}
          >
            AI Modules
          </p>
          <div style={{ display: 'flex', flexDirection: 'column', gap: 2 }}>
            {MODULE_LINKS.map(({ id, icon: Icon, label, accent, href }) => (
              <button
                key={id}
                onClick={() => router.push(href)}
                style={{
                  display: 'flex',
                  alignItems: 'center',
                  gap: 10,
                  width: '100%',
                  height: 40,
                  background: 'transparent',
                  border: 'none',
                  borderRadius: 10,
                  cursor: 'pointer',
                  color: 'rgba(255,255,255,0.65)',
                  padding: '0 10px',
                  boxSizing: 'border-box',
                  transition: 'background 0.15s',
                }}
              >
                <div
                  style={{
                    width: 28,
                    height: 28,
                    borderRadius: 8,
                    background: `${accent}18`,
                    display: 'flex',
                    alignItems: 'center',
                    justifyContent: 'center',
                    flexShrink: 0,
                  }}
                >
                  <Icon size={13} color={accent} />
                </div>
                <span style={{ fontFamily: "'Inter', sans-serif", fontWeight: 500, fontSize: 13 }}>
                  {label}
                </span>
              </button>
            ))}
          </div>
        </div>
      )}

      <div style={{ flex: 1 }} />

      {/* Bottom Actions */}
      <div
        style={{
          borderTop: '1px solid rgba(110,200,74,0.12)',
          padding: collapsed ? '16px 12px' : '16px 24px',
          display: 'flex',
          flexDirection: 'column',
          gap: 6,
          flexShrink: 0,
        }}
      >
        <button
          type="button"
          aria-label="Open onboarding hub"
          onClick={() => {
            document.body.style.background = '#03160A';
            router.push('/onboarding');
          }}
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: collapsed ? 'center' : 'flex-start',
            gap: 12,
            width: '100%',
            height: 40,
            background: 'transparent',
            border: 'none',
            borderRadius: 8,
            cursor: 'pointer',
            color: 'rgba(255,255,255,0.65)',
            padding: collapsed ? 0 : '0 8px',
          }}
        >
          <LayoutGrid size={15} />
          {!collapsed && (
            <span style={{ fontFamily: "'Inter', sans-serif", fontWeight: 500, fontSize: 14 }}>
              Onboarding
            </span>
          )}
        </button>
        <button
          onClick={() => router.push('/login')}
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: collapsed ? 'center' : 'flex-start',
            gap: 10,
            width: '100%',
            height: 40,
            background: 'transparent',
            border: '1px solid #6EC84A',
            borderRadius: 10,
            cursor: 'pointer',
            color: '#FFFFFF',
            padding: collapsed ? 0 : '0 8px',
            boxSizing: 'border-box',
          }}
        >
          <LogOut size={15} />
          {!collapsed && (
            <span style={{ fontFamily: "'Inter', sans-serif", fontWeight: 500, fontSize: 14 }}>
              Logout
            </span>
          )}
        </button>
      </div>
    </div>
  );
}

export default function DashboardSidebar({
  collapsed,
  onToggleCollapse,
  mobileOpen,
  onMobileClose,
  ...rest
}: Props) {
  return (
    <SidebarShell
      collapsed={collapsed}
      collapsedWidth={72}
      expandedWidth={260}
      bg={DASHBOARD_THEME.sidebarBg}
      border="rgba(110,200,74,0.10)"
      className="dash-sidebar"
      mobileOpen={mobileOpen}
      onMobileClose={onMobileClose}
    >
      <Inner collapsed={collapsed} onToggleCollapse={onToggleCollapse} {...rest} />
    </SidebarShell>
  );
}
