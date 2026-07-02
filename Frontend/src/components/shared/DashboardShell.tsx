/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { type ReactNode, useCallback, useState } from 'react';
import BaseLayout from '@/components/shared/BaseLayout';
import BaseSidebar, {
  type BottomAction,
  type ModuleLink,
  type NavItem,
} from '@/components/shared/BaseSidebar';

export interface DashboardShellProps {
  initialSection: string;
  sections: Record<string, ReactNode>;
  navItems: NavItem<string>[];
  moduleLinks?: ModuleLink[];
  bottomActions?: BottomAction[];
  pageBg?: string;
  sidebarBg?: string;
  accentColor?: string;
  menuLabel?: string;
  modulesLabel?: string;
  showModules?: boolean;
  userInitials?: string;
  onSectionChange?: (section: string) => boolean | void;
}

function DashboardShell({
  initialSection,
  sections,
  navItems,
  moduleLinks,
  bottomActions,
  pageBg = '#0C1A10',
  sidebarBg = '#0A1F12',
  accentColor = '#6EC84A',
  menuLabel = 'Menu',
  modulesLabel = 'AI Modules',
  showModules = true,
  userInitials = 'MS',
  onSectionChange,
}: DashboardShellProps) {
  const [activeSection, setActiveSection] = useState(initialSection);
  const [collapsed, setCollapsed] = useState(false);
  const [mobileOpen, setMobileOpen] = useState(false);

  const handleSectionChange = useCallback((section: string) => {
    if (onSectionChange) {
      const handled = onSectionChange(section);
      if (handled) return;
    }
    setActiveSection(section);
    setMobileOpen(false);
  }, [onSectionChange]);

  return (
    <BaseLayout
      activeSection={activeSection}
      pageBg={pageBg}
      userInitials={userInitials}
      onMobileMenuToggle={setMobileOpen}
      sidebar={
        <BaseSidebar
          activeSection={activeSection}
          onSectionChange={handleSectionChange}
          collapsed={collapsed}
          onToggleCollapse={() => setCollapsed((value) => !value)}
          mobileOpen={mobileOpen}
          onMobileClose={() => setMobileOpen(false)}
          navItems={navItems}
          moduleLinks={moduleLinks}
          bottomActions={bottomActions}
          sidebarBg={sidebarBg}
          accentColor={accentColor}
          menuLabel={menuLabel}
          modulesLabel={modulesLabel}
          showModules={showModules}
        />
      }
    >
      {sections[activeSection]}
    </BaseLayout>
  );
}

export default DashboardShell;
