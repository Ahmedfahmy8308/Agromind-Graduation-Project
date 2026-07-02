/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { ModuleInput } from '@/components/shared/ModuleInput';
import type { ModuleTheme } from '@/lib/types';
import type { ElementType } from 'react';

const AQUA_THEME: ModuleTheme = {
  primary: '#7AD2D2',
  primaryFaded: 'rgba(122,210,210,0.45)',
  background: '#052331',
  backgroundFocused: 'rgba(5,35,49,0.95)',
  textColor: '#E0E8E8',
  textFaded: 'rgba(224,232,232,0.38)',
  errorColor: 'rgba(122,210,210,0.85)',
};

interface AquaInputProps {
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

export function AquaInput(props: AquaInputProps) {
  return <ModuleInput {...props} theme={AQUA_THEME} />;
}
