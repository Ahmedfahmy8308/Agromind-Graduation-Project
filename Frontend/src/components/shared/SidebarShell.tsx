/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

export interface SidebarShellProps {
  children: React.ReactNode;
  /** Desktop sidebar */
  collapsed: boolean;
  collapsedWidth?: number;
  expandedWidth?: number;
  bg: string;
  border?: string;
  className?: string;
  /** Mobile sidebar */
  mobileOpen: boolean;
  onMobileClose: () => void;
  mobileWidth?: number;
}

export function SidebarShell({
  children,
  collapsed,
  collapsedWidth = 72,
  expandedWidth = 268,
  bg,
  border,
  className = 'module',
  mobileOpen,
  onMobileClose,
  mobileWidth = 280,
}: SidebarShellProps) {
  const desktopW = collapsed ? collapsedWidth : expandedWidth;

  return (
    <>
      {/* Desktop */}
      <aside
        className={`${className}-sidebar-desktop`}
        style={{
          width: desktopW,
          minWidth: desktopW,
          height: '100%',
          background: bg,
          borderRight: border ? `1px solid ${border}` : undefined,
          display: 'flex',
          flexDirection: 'column',
          transition: 'width 0.25s ease, min-width 0.25s ease',
          overflow: 'hidden',
          boxSizing: 'border-box',
          flexShrink: 0,
          position: 'relative',
          zIndex: 10,
        }}
      >
        {children}
      </aside>
      {/* Mobile Backdrop */}
      {mobileOpen && (
        <div
          onClick={onMobileClose}
          style={{ position: 'fixed', inset: 0, background: 'rgba(0,0,0,0.55)', zIndex: 40 }}
        />
      )}
      {/* Mobile Slide-in */}
      <aside
        className={`${className}-sidebar-mobile`}
        style={{
          position: 'fixed',
          top: 0,
          left: 0,
          width: mobileWidth,
          height: '100%',
          background: bg,
          zIndex: 50,
          transform: mobileOpen ? 'translateX(0)' : 'translateX(-100%)',
          transition: 'transform 0.3s cubic-bezier(0.22,1,0.36,1)',
          boxShadow: mobileOpen ? '6px 0 40px rgba(0,0,0,0.55)' : 'none',
          overflow: 'hidden',
          display: 'flex',
          flexDirection: 'column',
          boxSizing: 'border-box',
        }}
      >
        {children}
      </aside>
      <style>{`
        .${className}-sidebar-desktop { display: flex !important; }
        .${className}-sidebar-mobile  { display: flex !important; }
        @media (max-width: 767px) {
          .${className}-sidebar-desktop { display: none !important; }
          .module-sidebar-collapse-btn--desktop { display: none !important; }
          .module-sidebar-close-btn--mobile { display: flex !important; }
        }
      `}</style>{' '}
    </>
  );
}
