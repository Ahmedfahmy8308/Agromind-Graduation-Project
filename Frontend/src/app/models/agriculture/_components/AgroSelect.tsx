/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { ModuleSelect } from '@/components/shared/ModuleSelect';
import type { ModuleTheme } from '@/lib/types';
import type { SelectOption } from '@/lib/types';
import type { ElementType } from 'react';

const AGRO_THEME: ModuleTheme = {
  primary: '#6EC84A',
  primaryFaded: 'rgba(110,200,74,0.45)',
  background: '#0D2B1A',
  backgroundFocused: 'rgba(13,43,26,0.95)',
  textColor: '#E0E8E8',
  textFaded: 'rgba(224,232,232,0.35)',
  errorColor: 'rgba(110,200,74,0.85)',
};

/** @deprecated Use SelectOption from "@/types" directly */
export type AgroSelectOption = SelectOption;

interface AgroSelectProps {
  label: string;
  icon?: ElementType;
  value: string;
  onChange: (v: string) => void;
  options: AgroSelectOption[];
  placeholder?: string;
  error?: string;
}

export function AgroSelect(props: AgroSelectProps) {
  return <ModuleSelect {...props} theme={AGRO_THEME} />;
}
