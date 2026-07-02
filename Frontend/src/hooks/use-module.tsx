/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { MODULE_THEMES } from '@/lib/themes/module-themes';
import { SIDEBAR_THEMES } from '@/lib/navigation/module-nav-items';
import { useModuleTheme } from './use-theme';

/**
 * Hook to get current module configuration
 */
export function useModule() {
  const moduleId = useModuleTheme();

  if (!moduleId) {
    return {
      moduleId: null,
      theme: null,
      sidebarTheme: null,
    };
  }

  return {
    moduleId,
    theme: MODULE_THEMES[moduleId],
    sidebarTheme: SIDEBAR_THEMES[moduleId],
  };
}
