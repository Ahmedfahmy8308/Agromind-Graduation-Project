/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';
import ModulePageLayout from '@/components/shared/ModulePageLayout';
import { WEATHER_NAV_ITEMS, SIDEBAR_THEMES } from '@/lib/navigation/module-nav-items';

interface Props {
  children: React.ReactNode;
}

export default function WeatherPageLayout({ children }: Props) {
  return (
    <ModulePageLayout
      navItems={WEATHER_NAV_ITEMS}
      theme={SIDEBAR_THEMES.weather}
      defaultRoute="/models/weather/flood-probability"
      layoutBg="#A84E09"
      homeResetBg="#A84E09"
      className="wthr"
      mainBg="rgba(145,86,34,0.47)"
      mainBorder="#FF750B"
    >
      {children}
    </ModulePageLayout>
  );
}
