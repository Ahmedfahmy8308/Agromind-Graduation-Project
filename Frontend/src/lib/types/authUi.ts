/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { ElementType, ReactNode } from 'react';
// Note: OnboardingModule was moved to types/modules.ts for canonical definition.

export interface Role {
  id: string;
  icon: ElementType;
  label: string;
  color: string;
}

export interface InputFieldProps {
  icon: ElementType;
  placeholder: string;
  type?: string;
  value: string;
  onChange: (v: string) => void;
  rightEl?: ReactNode;
}
