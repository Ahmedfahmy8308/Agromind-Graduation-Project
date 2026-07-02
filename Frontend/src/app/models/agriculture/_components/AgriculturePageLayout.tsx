/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';
import ModulePageLayout from '@/components/shared/ModulePageLayout';
import { AGRICULTURE_NAV_ITEMS, SIDEBAR_THEMES } from '@/lib/navigation/module-nav-items';

interface Props {
  children: React.ReactNode;
}

export default function AgriculturePageLayout({ children }: Props) {
  return (
    <ModulePageLayout
      navItems={AGRICULTURE_NAV_ITEMS}
      theme={SIDEBAR_THEMES.agriculture}
      defaultRoute="/models/agriculture/crop-yield"
      layoutBg="#091409"
      homeResetBg="#091409"
      className="agro"
      radialGradients={
        'radial-gradient(ellipse 70% 55% at 5% 5%, rgba(58,140,47,0.18) 0%, transparent 55%), ' +
        'radial-gradient(ellipse 55% 50% at 95% 95%, rgba(58,140,47,0.10) 0%, transparent 50%), ' +
        'radial-gradient(ellipse 40% 40% at 90% 10%, rgba(58,140,47,0.06) 0%, transparent 50%), ' +
        '#091409'
      }
    >
      {children}
    </ModulePageLayout>
  );
}
