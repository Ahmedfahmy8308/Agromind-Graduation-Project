/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { Home, LogOut, Wheat, Fish, Cloud, Zap } from 'lucide-react';
import { logout } from '@/lib/api/Auth';
import { type BottomAction, type ModuleLink } from '@/components/shared/BaseSidebar';

interface RouterLike {
  push: (href: string) => void;
}

export const AI_MODULE_LINKS: ModuleLink[] = [
  {
    id: 'agriculture',
    icon: Wheat,
    label: 'Agriculture AI',
    accent: '#6EC84A',
    href: '/chat/agriculture',
  },
  {
    id: 'aquaculture',
    icon: Fish,
    label: 'Aquaculture AI',
    accent: '#7AD2D2',
    href: '/chat/aquaculture',
  },
  {
    id: 'weather',
    icon: Cloud,
    label: 'Weather AI',
    accent: '#FF750B',
    href: '/chat/weather',
  },
  {
    id: 'energy',
    icon: Zap,
    label: 'Energy AI',
    accent: '#BC9A7E',
    href: '/chat/energy',
  },
];

export function createDashboardBottomActions(router: RouterLike): BottomAction[] {
  return [
    {
      id: 'home',
      icon: Home,
      label: 'Home',
      onClick: () => {
        document.body.style.background = '#03160A';
        router.push('/onboarding');
      },
    },
    {
      id: 'logout',
      icon: LogOut,
      label: 'Logout',
      onClick: async () => {
        try {
          await logout();
        } finally {
          if (typeof window !== 'undefined') {
            sessionStorage.removeItem('agromind_name');
            localStorage.removeItem('agromind_token');
          }
          router.push('/login');
        }
      },
      variant: 'primary',
    },
  ];
}
