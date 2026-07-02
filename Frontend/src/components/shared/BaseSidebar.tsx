/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useRouter } from 'next/navigation';
import Image from 'next/image';
import { motion } from 'framer-motion';
import { ChevronLeft, ChevronRight } from 'lucide-react';
import { SidebarShell } from './SidebarShell';

export interface NavItem<T extends string = string> {
  id: T;
  icon: React.ElementType;
  label: string;
}

export interface ModuleLink {
  id: string;
  icon: React.ElementType;
  label: string;
  accent: string;
  href: string;
}

export interface BottomAction {
  id: string;
  icon: React.ElementType;
  label: string;
  onClick: () => void;
  variant?: 'default' | 'primary';
}

interface BaseSidebarProps<T extends string> {
  activeSection: T;
  onSectionChange: (s: T) => void;
  collapsed: boolean;
  onToggleCollapse: () => void;
  mobileOpen: boolean;
  onMobileClose: () => void;
  navItems: NavItem<T>[];
  moduleLinks?: ModuleLink[];
  bottomActions?: BottomAction[];
  sidebarBg?: string;
  accentColor?: string;
  menuLabel?: string;
  modulesLabel?: string;
  showModules?: boolean;
}

type InnerProps<T extends string> = Omit<
  BaseSidebarProps<T>,
  'mobileOpen' | 'onMobileClose' | 'sidebarBg'
>;

function SidebarInner<T extends string>({
  activeSection,
  onSectionChange,
  collapsed,
  onToggleCollapse,
  navItems,
  moduleLinks = [],
  bottomActions = [],
  accentColor = '#6EC84A',
  menuLabel = 'Menu',
  modulesLabel = 'AI Modules',
  showModules = true,
}: InnerProps<T>) {
  const router = useRouter();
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
          aria-label={collapsed ? 'Expand sidebar' : 'Collapse sidebar'}
          className="base-sidebar-collapse-btn base-sidebar-collapse-btn--desktop"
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

      {/* Nav */}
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
            {menuLabel}
          </p>
        )}
        {navItems.map(({ id, icon: Icon, label }) => {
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
                background: active ? `${accentColor}24` : 'transparent',
                border: 'none',
                borderRadius: 12,
                cursor: 'pointer',
                color: active ? accentColor : 'rgba(255,255,255,0.7)',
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
                  background: accentColor,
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
      {!collapsed && showModules && moduleLinks.length > 0 && (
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
            {modulesLabel}
          </p>
          <div style={{ display: 'flex', flexDirection: 'column', gap: 2 }}>
            {moduleLinks.map(({ id, icon: Icon, label, accent, href }) => (
              <button
                key={id}
                onClick={() => router.push(href)}
                className="base-sidebar-module-btn"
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
      {bottomActions.length > 0 && (
        <div
          style={{
            borderTop: `1px solid ${accentColor}1F`,
            padding: collapsed ? '16px 12px' : '16px 24px',
            display: 'flex',
            flexDirection: 'column',
            gap: 6,
            flexShrink: 0,
          }}
        >
          {bottomActions.map(({ id, icon: Icon, label, onClick, variant = 'default' }) => (
            <button
              key={id}
              onClick={onClick}
              aria-label={label}
              style={{
                display: 'flex',
                alignItems: 'center',
                justifyContent: collapsed ? 'center' : 'flex-start',
                gap: 12,
                width: '100%',
                height: 40,
                background: 'transparent',
                border: variant === 'primary' ? `1px solid ${accentColor}` : 'none',
                borderRadius: variant === 'primary' ? 10 : 8,
                cursor: 'pointer',
                color: '#FFFFFF',
                padding: collapsed ? 0 : '0 8px',
                boxSizing: 'border-box',
              }}
            >
              <Icon size={15} />
              {!collapsed && (
                <span style={{ fontFamily: "'Inter', sans-serif", fontWeight: 500, fontSize: 14 }}>
                  {label}
                </span>
              )}
            </button>
          ))}
        </div>
      )}
    </div>
  );
}

export default function BaseSidebar<T extends string>({
  collapsed,
  onToggleCollapse,
  mobileOpen,
  onMobileClose,
  sidebarBg = '#0A1F12',
  accentColor = '#6EC84A',
  ...rest
}: BaseSidebarProps<T>) {
  return (
    <SidebarShell
      collapsed={collapsed}
      collapsedWidth={72}
      expandedWidth={260}
      bg={sidebarBg}
      border={`${accentColor}1A`}
      className="base-sidebar"
      mobileOpen={mobileOpen}
      onMobileClose={onMobileClose}
    >
      <SidebarInner
        collapsed={collapsed}
        onToggleCollapse={onToggleCollapse}
        accentColor={accentColor}
        {...rest}
      />
    </SidebarShell>
  );
}
