/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import React from 'react';
import { type LucideIcon } from 'lucide-react';
import {
  ModuleToolHeader,
  ModuleSectionLabel,
  ModuleFormCard,
  ModuleSubmitButton,
  ModuleResultCard,
  ModuleSummaryChip,
  ModuleGlobalStyles,
  type ModuleUITheme,
} from '@/components/shared/ModuleUI';
import { MODULE_UI_THEMES } from '@/lib/themes/module-themes';

const T: ModuleUITheme = MODULE_UI_THEMES.agriculture;

export function AgroToolHeader(p: {
  icon: LucideIcon;
  title: string;
  highlight: string;
  description: string;
}) {
  return <ModuleToolHeader {...p} theme={T} />;
}
export function AgroSectionLabel(p: { children: React.ReactNode; marginBottom?: number }) {
  return <ModuleSectionLabel {...p} theme={T} />;
}
export function AgroFormCard(p: {
  children: React.ReactNode;
  className?: string;
  style?: React.CSSProperties;
}) {
  return <ModuleFormCard {...p} theme={T} />;
}
export function AgroSubmitButton(p: {
  onClick: () => void;
  loading: boolean;
  icon: LucideIcon;
  label: string;
  loadingLabel?: string;
  marginTop?: number;
}) {
  return <ModuleSubmitButton {...p} theme={T} />;
}
export function AgroResultCard(p: { show: boolean; children: React.ReactNode }) {
  return <ModuleResultCard {...p} theme={T} />;
}
export function AgroSummaryChip(p: { label: string; value: string }) {
  return <ModuleSummaryChip {...p} theme={T} />;
}
export function AgroGlobalStyles({ extra = '' }: { extra?: string }) {
  return <ModuleGlobalStyles prefix="agro" extra={extra} />;
}
