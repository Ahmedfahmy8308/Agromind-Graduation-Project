/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';
import ModulePageLayout from '@/components/shared/ModulePageLayout';
import { AQUACULTURE_NAV_ITEMS, SIDEBAR_THEMES } from '@/lib/navigation/module-nav-items';

interface Props {
  children: React.ReactNode;
}

export default function AquaculturePageLayout({ children }: Props) {
  return (
    <ModulePageLayout
      navItems={AQUACULTURE_NAV_ITEMS}
      theme={SIDEBAR_THEMES.aquaculture}
      defaultRoute="/models/aquaculture/fish-growth"
      layoutBg="#020E14"
      homeResetBg="#020E14"
      className="aqua"
      radialGradients={
        'radial-gradient(ellipse 70% 55% at 5% 5%, rgba(43,119,119,0.18) 0%, transparent 55%), ' +
        'radial-gradient(ellipse 55% 50% at 95% 95%, rgba(43,119,119,0.10) 0%, transparent 50%), ' +
        'radial-gradient(ellipse 40% 40% at 90% 10%, rgba(43,119,119,0.06) 0%, transparent 50%), ' +
        '#020E14'
      }
    >
      {children}
    </ModulePageLayout>
  );
}
