/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useSyncExternalStore } from 'react';
import { useRouter, usePathname } from 'next/navigation';
import Image from 'next/image';
import { motion } from 'framer-motion';
import { ChevronLeft, ChevronRight, Home, LogOut, X } from 'lucide-react';
import type { NavItem, ModuleSidebarTheme } from '@/lib/types';
import { SidebarShell, type SidebarShellProps } from './SidebarShell';
import { logout } from '@/lib/api/Auth';

interface InnerProps {
  collapsed: boolean;
  onToggleCollapse: () => void;
  onMobileClose?: () => void;
  navItems: readonly NavItem[];
  theme: ModuleSidebarTheme;
  defaultRoute: string;
  homeResetBg?: string;
}

function ModuleSidebarInner({
  collapsed,
  onToggleCollapse,
  onMobileClose,
  navItems,
  theme,
  defaultRoute,
  homeResetBg,
}: InnerProps) {
  const router = useRouter();
  const pathname = usePathname();
  const mounted = useSyncExternalStore(
    () => () => {},
    () => true,
    () => false,
  );

  const isActive = (href: string) => {
    if (!mounted) return false;
    return href === defaultRoute
      ? pathname === href.split('/').slice(0, -1).join('/') || pathname.startsWith(href)
      : pathname.startsWith(href);
  };

  const handleHome = () => {
    if (homeResetBg) document.body.style.background = homeResetBg;
    router.push('/onboarding');
  };

  return (
    <div
      style={{
        display: 'flex',
        flexDirection: 'column',
        height: '100%',
        width: '100%',
        overflow: 'hidden',
      }}
    >
      {/* Header */}
      <div
        style={{
          display: 'flex',
          alignItems: 'center',
          justifyContent: collapsed ? 'center' : 'space-between',
          padding: collapsed ? '20px 0' : '20px 24px',
          minHeight: 72,
          flexShrink: 0,
          borderBottom: `1px solid ${theme.border}`,
          position: 'relative',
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
        {/* Desktop collapse btn */}
        <button
          onClick={onToggleCollapse}
          aria-label={collapsed ? 'Expand sidebar' : 'Collapse sidebar'}
          className="module-sidebar-collapse-btn module-sidebar-collapse-btn--desktop"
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
        {/* Mobile close btn */}
        {onMobileClose && (
          <button
            onClick={onMobileClose}
            aria-label="Close sidebar"
            className="module-sidebar-close-btn--mobile"
            style={{
              display: 'none',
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
            <X size={14} />
          </button>
        )}
      </div>

      {/* Section Label */}
      {!collapsed && (
        <div style={{ padding: '20px 24px 8px', flexShrink: 0 }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
            <div
              style={{
                width: 26,
                height: 26,
                borderRadius: 8,
                background: theme.gradient,
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
              }}
            >
              <theme.icon size={13} color="#FFFFFF" />
            </div>
            <p
              style={{
                fontFamily: "'Inter', sans-serif",
                fontWeight: 700,
                fontSize: 10,
                letterSpacing: '0.8px',
                textTransform: 'uppercase',
                color: 'rgba(255,255,255,0.35)',
              }}
            >
              {theme.label}
            </p>
          </div>
        </div>
      )}
      {collapsed && <div style={{ height: 18, flexShrink: 0 }} />}

      {/* Nav Items */}
      <nav
        style={{
          padding: collapsed ? '0 10px' : '0 12px',
          flexShrink: 0,
          display: 'flex',
          flexDirection: 'column',
          gap: 2,
        }}
      >
        {navItems.map(({ id, icon: Icon, label, href }) => {
          const active = isActive(href);
          return (
            <motion.button
              key={id}
              onClick={() => {
                router.push(href);
                onMobileClose?.();
              }}
              whileTap={{ scale: 0.97 }}
              title={collapsed ? label : undefined}
              style={{
                display: 'flex',
                alignItems: 'center',
                justifyContent: collapsed ? 'center' : 'flex-start',
                gap: 12,
                width: '100%',
                height: 44,
                background: active ? theme.activeBg : 'transparent',
                border: 'none',
                borderRadius: 12,
                cursor: 'pointer',
                color: active ? theme.accent : 'rgba(255,255,255,0.70)',
                padding: collapsed ? 0 : '0 12px',
                boxSizing: 'border-box',
                position: 'relative',
                transition: 'background 0.18s, color 0.18s',
              }}
            >
              <div
                style={{
                  position: 'absolute',
                  left: 0,
                  top: 'calc(50% - 10px)',
                  width: 3,
                  height: 20,
                  borderRadius: '0 3px 3px 0',
                  background: theme.accent,
                  opacity: active ? 1 : 0,
                  transform: active ? 'scaleY(1)' : 'scaleY(0)',
                  transition: 'opacity 0.18s, transform 0.18s',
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
                    whiteSpace: 'nowrap',
                    overflow: 'hidden',
                    textOverflow: 'ellipsis',
                  }}
                >
                  {label}
                </span>
              )}
            </motion.button>
          );
        })}
      </nav>

      <div style={{ flex: 1 }} />

      {/* Bottom Actions */}
      <div
        style={{
          borderTop: `1px solid ${theme.border}`,
          padding: collapsed ? '14px 10px' : '14px 20px',
          display: 'flex',
          flexDirection: 'column',
          gap: 4,
          flexShrink: 0,
        }}
      >
        <button
          onClick={handleHome}
          aria-label="Home"
          title={collapsed ? 'Home' : undefined}
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: collapsed ? 'center' : 'flex-start',
            gap: 10,
            width: '100%',
            height: 40,
            background: 'transparent',
            border: 'none',
            borderRadius: 10,
            cursor: 'pointer',
            color: 'rgba(255,255,255,0.6)',
            padding: collapsed ? 0 : '0 8px',
          }}
        >
          <Home size={15} />
          {!collapsed && (
            <span style={{ fontFamily: "'Inter', sans-serif", fontWeight: 500, fontSize: 13.5 }}>
              Home
            </span>
          )}
        </button>
        <button
          onClick={async () => {
            try {
              await logout();
            } finally {
              if (typeof window !== 'undefined') {
                sessionStorage.removeItem('agromind_name');
                localStorage.removeItem('agromind_token');
              }
              router.push('/login');
            }
          }}
          aria-label="Logout"
          title={collapsed ? 'Logout' : undefined}
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: collapsed ? 'center' : 'flex-start',
            gap: 10,
            width: '100%',
            height: 40,
            background: 'transparent',
            border: `1px solid ${theme.logoutAccent ?? theme.accent}`,
            borderRadius: 8,
            cursor: 'pointer',
            color: '#FFFFFF',
            padding: collapsed ? 0 : '0 8px',
            boxSizing: 'border-box',
          }}
        >
          <LogOut size={15} />
          {!collapsed && (
            <span style={{ fontFamily: "'Inter', sans-serif", fontWeight: 500, fontSize: 13.5 }}>
              Logout
            </span>
          )}
        </button>
      </div>
    </div>
  );
}

export interface ModuleSidebarProps extends Omit<SidebarShellProps, 'children' | 'bg' | 'border'> {
  onToggleCollapse: () => void;
  navItems: readonly NavItem[];
  theme: ModuleSidebarTheme;
  defaultRoute: string;
  homeResetBg?: string;
}

export default function ModuleSidebar({
  collapsed,
  onToggleCollapse,
  mobileOpen,
  onMobileClose,
  navItems,
  theme,
  defaultRoute,
  homeResetBg,
  className = 'module',
}: ModuleSidebarProps) {
  return (
    <SidebarShell
      collapsed={collapsed}
      mobileOpen={mobileOpen}
      onMobileClose={onMobileClose}
      bg={theme.bg}
      border={theme.border}
      className={className}
    >
      <ModuleSidebarInner
        collapsed={collapsed}
        onToggleCollapse={onToggleCollapse}
        onMobileClose={onMobileClose}
        navItems={navItems}
        theme={theme}
        defaultRoute={defaultRoute}
        homeResetBg={homeResetBg}
      />
    </SidebarShell>
  );
}
