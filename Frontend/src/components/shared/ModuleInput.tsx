/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState, type ElementType } from 'react';
import type { ModuleTheme } from '@/lib/types';

export type { ModuleTheme };

interface ModuleInputProps {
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
  theme: ModuleTheme;
}

export function ModuleInput({
  id,
  label,
  icon: Icon,
  placeholder,
  type = 'text',
  value,
  onChange,
  min,
  max,
  step,
  unit,
  error,
  hint,
  theme,
}: ModuleInputProps) {
  const [focused, setFocused] = useState(false);

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
      <label
        htmlFor={id}
        style={{
          fontFamily: "'Inter', sans-serif",
          fontWeight: 500,
          fontSize: 13,
          color: 'rgba(255,255,255,0.82)',
          letterSpacing: '0.01em',
        }}
      >
        {label}
      </label>
      <div style={{ position: 'relative' }}>
        {Icon && (
          <div
            aria-hidden
            style={{
              position: 'absolute',
              left: 14,
              top: '50%',
              transform: 'translateY(-50%)',
              color: focused ? theme.primary : theme.primaryFaded,
              pointerEvents: 'none',
              transition: 'color 0.2s',
              display: 'flex',
            }}
          >
            <Icon size={15} />
          </div>
        )}
        <input
          id={id}
          type={type}
          placeholder={placeholder}
          value={value}
          onChange={(e) => onChange(e.target.value)}
          onFocus={() => setFocused(true)}
          onBlur={() => setFocused(false)}
          autoComplete="off"
          {...(min !== undefined ? { min } : {})}
          {...(max !== undefined ? { max } : {})}
          {...(step !== undefined ? { step } : {})}
          style={{
            width: '100%',
            height: 48,
            background: focused ? theme.backgroundFocused : theme.background,
            border: error
              ? `1px solid ${theme.errorColor || 'rgba(248,113,113,0.65)'}`
              : focused
              ? `1px solid ${theme.primary}`
              : '1px solid rgba(255,255,255,0.09)',
            borderRadius: 12,
            color: theme.textColor,
            fontFamily: "'Inter', sans-serif",
            fontSize: 16,
            fontWeight: 400,
            padding: Icon
              ? unit
                ? '0 52px 0 42px'
                : '0 16px 0 42px'
              : unit
              ? '0 52px 0 16px'
              : '0 16px',
            outline: 'none',
            boxSizing: 'border-box',
            transition: 'border-color 0.2s, background 0.2s',
            caretColor: theme.primary,
            boxShadow: 'none',
          }}
        />
        {unit && (
          <span
            aria-hidden
            style={{
              position: 'absolute',
              right: 14,
              top: '50%',
              transform: 'translateY(-50%)',
              color: theme.textFaded,
              fontSize: 12,
              fontFamily: "'Inter', sans-serif",
              fontWeight: 500,
              pointerEvents: 'none',
              whiteSpace: 'nowrap',
            }}
          >
            {unit}
          </span>
        )}
      </div>
      {error && (
        <p
          style={{
            fontFamily: "'Inter', sans-serif",
            fontSize: 11.5,
            color: theme.errorColor || '#F87171',
            marginTop: -2,
          }}
        >
          {error}
        </p>
      )}
      {hint && !error && (
        <p
          style={{
            fontFamily: "'Inter', sans-serif",
            fontSize: 11.5,
            color: theme.textFaded,
            marginTop: -2,
          }}
        >
          {hint}
        </p>
      )}
    </div>
  );
}
