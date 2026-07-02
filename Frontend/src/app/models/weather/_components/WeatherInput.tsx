/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { ModuleInput } from '@/components/shared/ModuleInput';
import type { ModuleTheme } from '@/lib/types';
import type { ElementType } from 'react';

const WEATHER_THEME: ModuleTheme = {
  primary: '#FF750B',
  primaryFaded: 'rgba(192,103,34,0.50)',
  background: '#452004',
  backgroundFocused: 'rgba(69,32,4,0.95)',
  textColor: '#FFF3EC',
  textFaded: 'rgba(255,243,236,0.38)',
  errorColor: '#F87171',
};

interface WeatherInputProps {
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

export function WeatherInput(props: WeatherInputProps) {
  return <ModuleInput {...props} theme={WEATHER_THEME} />;
}
