/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';
import ModulePageLayout from '@/components/shared/ModulePageLayout';
import { ENERGY_NAV_ITEMS, SIDEBAR_THEMES } from '@/lib/navigation/module-nav-items';

interface Props {
  children: React.ReactNode;
}

export default function EnergyPageLayout({ children }: Props) {
  return (
    <ModulePageLayout
      navItems={ENERGY_NAV_ITEMS}
      theme={SIDEBAR_THEMES.energy}
      defaultRoute="/models/energy/solar-forecast"
      layoutBg="#714836"
      homeResetBg="#714836"
      className="nrgy"
      mainBg="rgba(113,72,54,0.72)"
      mainBorder="#47281A"
    >
      {children}
    </ModulePageLayout>
  );
}
