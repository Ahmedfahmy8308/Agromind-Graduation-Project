/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { LucideIcon } from 'lucide-react';

// ── Footer ────────────────────────────────────────────────────────────────────

export interface FooterLink {
  label: string;
  href: string;
}

// ── Module Input Theme ──────────────────────────────────────────────────────────

export interface ModuleTheme {
  primary: string;
  primaryFaded: string;
  background: string;
  backgroundFocused: string;
  textColor: string;
  textFaded: string;
  errorColor?: string;
}

// ── Select ────────────────────────────────────────────────────────────────────

export interface SelectOption {
  value: string;
  label: string;
}

// ── Sidebar Theme ─────────────────────────────────────────────────────────────

export interface ModuleSidebarTheme {
  bg: string;
  accent: string;
  gradient: string;
  activeBg: string;
  border: string;
  logoutAccent?: string;
  icon: LucideIcon;
  label: string;
}
