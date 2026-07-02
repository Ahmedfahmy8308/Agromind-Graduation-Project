/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { ModuleInput } from '@/components/shared/ModuleInput';
import type { ModuleTheme } from '@/lib/types';
import type { ElementType } from 'react';

const AGRO_THEME: ModuleTheme = {
  primary: '#6EC84A',
  primaryFaded: 'rgba(110,200,74,0.45)',
  background: '#0D2B1A',
  backgroundFocused: 'rgba(13,43,26,0.95)',
  textColor: '#E0E8E8',
  textFaded: 'rgba(224,232,232,0.38)',
  errorColor: 'rgba(110,200,74,0.85)',
};

interface AgroInputProps {
  id?: string;
  label: string;
  icon?: ElementType;
  placeholder?: string;
  type?: 'text' | 'number';
  value: string;
  onChange: (v: string) => void;
  min?: number;
  max?: number;
  step?: number;
  unit?: string;
  error?: string;
  hint?: string;
}

export function AgroInput(props: AgroInputProps) {
  return <ModuleInput {...props} theme={AGRO_THEME} />;
}
