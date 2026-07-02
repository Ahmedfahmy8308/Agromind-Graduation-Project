/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useEffect, useState, Suspense } from 'react';
import { useRouter } from 'next/navigation';
import { LayoutDashboard, BarChart3, User, Shield, Loader2 } from 'lucide-react';
import { type NavItem } from '@/components/shared/BaseSidebar';
import DashboardShell from '@/components/shared/DashboardShell';
import { AI_MODULE_LINKS, createDashboardBottomActions } from '@/components/shared/dashboardConfig';
import DashboardAdmin from './_components/DashboardAdmin';
import { getCurrentUser } from '@/lib/api/Auth';

const NAV_ITEMS: NavItem<string>[] = [
  { id: 'overview', icon: LayoutDashboard, label: 'Overview' },
  { id: 'analytics', icon: BarChart3, label: 'Analytics' },
  { id: 'profile', icon: User, label: 'Profile & Settings' },
  { id: 'admin', icon: Shield, label: 'Admin Panel' },
];

function AdminPageContent() {
  const router = useRouter();
  const [loading, setLoading] = useState(true);
  const [userInitials, setUserInitials] = useState('…');

  useEffect(() => {
    let cancelled = false;
    getCurrentUser()
      .then((u) => {
        if (cancelled) return;
        if (u.role !== 'Admin') {
          router.push('/dashboard');
          return;
        }
        const a = (u.firstName?.trim()[0] ?? '?').toUpperCase();
        const b = (u.lastName?.trim()[0] ?? '').toUpperCase();
        setUserInitials(`${a}${b}`.slice(0, 2));
        setLoading(false);
      })
      .catch(() => {
        if (!cancelled) {
          router.push('/login');
        }
      });
    return () => {
      cancelled = true;
    };
  }, [router]);

  const handleSectionChange = (section: string) => {
    if (section !== 'admin') {
      router.push(`/dashboard?section=${section}`);
      return true; // handled, block local state change
    }
    return false;
  };

  if (loading) {
    return (
      <div
        style={{
          display: 'flex',
          flexDirection: 'column',
          alignItems: 'center',
          justifyContent: 'center',
          height: '100vh',
          background: '#0C1A10',
          gap: 12,
        }}
      >
        <Loader2 className="animate-spin" size={32} style={{ color: '#6EC84A' }} />
        <span style={{ color: 'rgba(255,255,255,0.4)', fontSize: 14 }}>
          Verifying administrator credentials…
        </span>
      </div>
    );
  }

  const sections: Record<string, React.ReactNode> = {
    admin: <DashboardAdmin />,
  };

  return (
    <DashboardShell
      initialSection="admin"
      sections={sections}
      navItems={NAV_ITEMS}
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

export default function AdminPage() {
  return (
    <Suspense fallback={null}>
      <AdminPageContent />
    </Suspense>
  );
}
