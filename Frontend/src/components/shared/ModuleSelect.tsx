/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState, useRef, useEffect, type ElementType } from 'react';
import { ChevronDown, Check } from 'lucide-react';
import type { ModuleTheme, SelectOption } from '@/lib/types';

export type { SelectOption };

interface ModuleSelectProps {
  label: string;
  icon?: ElementType;
  value: string;
  onChange: (v: string) => void;
  options: SelectOption[];
  placeholder?: string;
  error?: string;
  theme: ModuleTheme;
}

export function ModuleSelect({
  label,
  icon: Icon,
  value,
  onChange,
  options,
  placeholder = 'Select an option',
  error,
  theme,
}: ModuleSelectProps) {
  const [open, setOpen] = useState(false);
  const [hoveredIdx, setHoveredIdx] = useState<number | null>(null);
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const handler = (e: MouseEvent) => {
      if (ref.current && !ref.current.contains(e.target as Node)) setOpen(false);
    };
    document.addEventListener('mousedown', handler);
    return () => document.removeEventListener('mousedown', handler);
  }, []);

  const selected = options.find((o) => o.value === value);
  const errBorder = `1px solid ${theme.errorColor || 'rgba(248,113,113,0.65)'}`;
  const openBorder = `1px solid ${theme.primary}`;

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
      <label
        style={{
          fontFamily: "'Inter',sans-serif",
          fontWeight: 500,
          fontSize: 13,
          color: 'rgba(255,255,255,0.82)',
          letterSpacing: '0.01em',
        }}
      >
        {label}
      </label>

      <div ref={ref} style={{ position: 'relative' }}>
        {/* Trigger */}
        <button
          type="button"
          onClick={() => setOpen((o) => !o)}
          style={{
            display: 'flex',
            alignItems: 'center',
            width: '100%',
            height: 48,
            background: open ? theme.backgroundFocused : theme.background,
            border: error ? errBorder : open ? openBorder : '1px solid rgba(255,255,255,0.09)',
            borderRadius: open ? '12px 12px 0 0' : 12,
            cursor: 'pointer',
            padding: Icon ? '0 40px 0 42px' : '0 40px 0 16px',
            boxSizing: 'border-box',
            outline: 'none',
            position: 'relative',
            transition: 'border-color 0.2s, background 0.2s, border-radius 0.15s',
          }}
        >
          {Icon && (
            <div
              aria-hidden
              style={{
                position: 'absolute',
                left: 14,
                top: '50%',
                transform: 'translateY(-50%)',
                color: open ? theme.primary : theme.primaryFaded,
                display: 'flex',
                transition: 'color 0.2s',
              }}
            >
              <Icon size={15} />
            </div>
          )}
          <span
            style={{
              flex: 1,
              textAlign: 'left',
              fontFamily: "'Inter',sans-serif",
              fontSize: 14,
              fontWeight: 400,
              color: selected ? theme.textColor : theme.textFaded,
              overflow: 'hidden',
              textOverflow: 'ellipsis',
              whiteSpace: 'nowrap',
              minWidth: 0,
            }}
          >
            {selected?.label ?? placeholder}
          </span>
          <div
            aria-hidden
            style={{
              position: 'absolute',
              right: 14,
              top: '50%',
              transform: `translateY(-50%) rotate(${open ? 180 : 0}deg)`,
              color: open ? theme.primary : theme.textFaded,
              display: 'flex',
              transition: 'transform 0.2s ease, color 0.2s',
            }}
          >
            <ChevronDown size={16} />
          </div>
        </button>

        {/* Dropdown */}
        {open && (
          <div
            style={{
              position: 'absolute',
              top: '100%',
              left: 0,
              right: 0,
              background: theme.background,
              border: openBorder,
              borderTop: 'none',
              borderRadius: '0 0 12px 12px',
              zIndex: 50,
              maxHeight: 220,
              overflowY: 'auto',
              boxShadow: '0 16px 40px rgba(0,0,0,0.45)',
              padding: '6px 0',
            }}
          >
            {options.map((opt, i) => {
              const isSel = opt.value === value;
              const isHov = hoveredIdx === i;
              return (
                <button
                  key={opt.value}
                  type="button"
                  onMouseEnter={() => setHoveredIdx(i)}
                  onMouseLeave={() => setHoveredIdx(null)}
                  onClick={() => {
                    onChange(opt.value);
                    setOpen(false);
                    setHoveredIdx(null);
                  }}
                  style={{
                    display: 'flex',
                    alignItems: 'center',
                    justifyContent: 'space-between',
                    width: '100%',
                    padding: '9px 16px',
                    border: 'none',
                    cursor: 'pointer',
                    textAlign: 'left',
                    outline: 'none',
                    transition: 'background 0.12s',
                    background: isSel
                      ? `${theme.primary}26`
                      : isHov
                      ? `${theme.primary}12`
                      : 'transparent',
                  }}
                >
                  <span
                    style={{
                      fontFamily: "'Inter',sans-serif",
                      fontSize: 14,
                      fontWeight: isSel ? 500 : 400,
                      color: isSel ? theme.primary : theme.textColor,
                    }}
                  >
                    {opt.label}
                  </span>
                  {isSel && <Check size={14} color={theme.primary} />}
                </button>
              );
            })}
          </div>
        )}
      </div>

      {error && (
        <p
          style={{
            fontFamily: "'Inter',sans-serif",
            fontSize: 11.5,
            color: theme.errorColor || '#F87171',
            marginTop: -2,
          }}
        >
          {error}
        </p>
      )}
    </div>
  );
}
