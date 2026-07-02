/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useEffect, useState } from 'react';
import { useRouter, useSearchParams } from 'next/navigation';
import { LayoutDashboard, BarChart3, User, Shield } from 'lucide-react';
import { type NavItem } from '@/components/shared/BaseSidebar';
import DashboardShell from '@/components/shared/DashboardShell';
import { AI_MODULE_LINKS, createDashboardBottomActions } from '@/components/shared/dashboardConfig';
import DashboardOverview from './DashboardOverview';
import DashboardAnalytics from './DashboardAnalytics';
import DashboardProfile from './DashboardProfile';
import { getCurrentUser } from '@/lib/api/Auth';

export type DashboardSection = 'overview' | 'analytics' | 'profile' | 'admin';

const NAV_ITEMS: NavItem<string>[] = [
  { id: 'overview', icon: LayoutDashboard, label: 'Overview' },
  { id: 'analytics', icon: BarChart3, label: 'Analytics' },
  { id: 'profile', icon: User, label: 'Profile & Settings' },
];

export default function DashboardLayout() {
  const router = useRouter();
  const searchParams = useSearchParams();
  const [userInitials, setUserInitials] = useState('…');
  const [userRole, setUserRole] = useState<string | null>(null);

  // Parse section from query params if available
  const querySection = searchParams.get('section');
  const initialSection =
    querySection === 'overview' || querySection === 'analytics' || querySection === 'profile'
      ? querySection
      : 'overview';

  useEffect(() => {
    let cancelled = false;
    getCurrentUser()
      .then((u) => {
        if (cancelled) return;
        setUserRole(u.role);
        const a = (u.firstName?.trim()[0] ?? '?').toUpperCase();
        const b = (u.lastName?.trim()[0] ?? '').toUpperCase();
        setUserInitials(`${a}${b}`.slice(0, 2));
      })
      .catch(() => {
        if (!cancelled) setUserInitials('U');
      });
    return () => {
      cancelled = true;
    };
  }, []);

  const isAdmin = userRole === 'Admin';
  const navItems = [
    ...NAV_ITEMS,
    ...(isAdmin ? [{ id: 'admin', icon: Shield, label: 'Admin Panel' }] : []),
  ];

  const sections: Record<string, React.ReactNode> = {
    overview: <DashboardOverview />,
    analytics: <DashboardAnalytics />,
    profile: <DashboardProfile />,
  };

  const handleSectionChange = (section: string) => {
    if (section === 'admin') {
      router.push('/dashboard/admin');
      return true; // handled, don't update internal state
    }
    return false; // let DashboardShell handle internally
  };

  return (
    <DashboardShell
      initialSection={initialSection}
      sections={sections}
      navItems={navItems}
      moduleLinks={AI_MODULE_LINKS}
      bottomActions={createDashboardBottomActions(router)}
      pageBg="#0C1A10"
      sidebarBg="#0A1F12"
      accentColor="#6EC84A"
      userInitials={userInitials}
      menuLabel="Menu"
      modulesLabel="AI Modules"
      showModules={true}
      onSectionChange={handleSectionChange}
    />
  );
}
