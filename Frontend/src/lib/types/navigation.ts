/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { LucideIcon } from 'lucide-react';

// ── Navigation Types ──────────────────────────────────────────────────────────

export interface NavLink {
  label: string;
  href: string;
}

export interface NavItem {
  id: string;
  icon: LucideIcon;
  label: string;
  href: string;
}
