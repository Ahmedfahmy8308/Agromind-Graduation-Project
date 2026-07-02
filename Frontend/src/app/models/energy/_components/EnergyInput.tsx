/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { ModuleInput } from '@/components/shared/ModuleInput';
import type { ModuleTheme } from '@/lib/types';
import type { ElementType } from 'react';

const ENERGY_THEME: ModuleTheme = {
  primary: '#BC9A7E',
  primaryFaded: 'rgba(188,154,126,0.50)',
  background: '#2A180A',
  backgroundFocused: 'rgba(42,24,10,0.95)',
  textColor: '#F5EDE4',
  textFaded: 'rgba(245,237,228,0.38)',
  errorColor: '#F87171',
};

interface EnergyInputProps {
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

export function EnergyInput(props: EnergyInputProps) {
  return <ModuleInput {...props} theme={ENERGY_THEME} />;
}
