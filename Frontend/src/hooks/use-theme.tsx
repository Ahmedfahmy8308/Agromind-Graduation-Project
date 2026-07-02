/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { usePathname } from 'next/navigation';
import type { ActiveModuleId } from '@/lib/types';

/**
 * Hook to detect current module theme based on pathname
 */
export function useModuleTheme(): ActiveModuleId | null {
  const pathname = usePathname();

  if (pathname.startsWith('/models/agriculture') || pathname.includes('/chat/agriculture')) {
    return 'agriculture';
  }
  if (pathname.startsWith('/models/aquaculture') || pathname.includes('/chat/aquaculture')) {
    return 'aquaculture';
  }
  if (pathname.startsWith('/models/energy') || pathname.includes('/chat/energy')) {
    return 'energy';
  }
  if (pathname.startsWith('/models/weather') || pathname.includes('/chat/weather')) {
    return 'weather';
  }

  return null;
}
