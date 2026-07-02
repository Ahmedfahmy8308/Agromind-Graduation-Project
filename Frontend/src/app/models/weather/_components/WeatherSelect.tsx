/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState, useRef, useEffect, type ElementType } from 'react';
import { ChevronDown, Check } from 'lucide-react';
import type { SelectOption } from '@/lib/types';

/** @deprecated Use SelectOption from "@/types" directly */
export type WeatherSelectOption = SelectOption;

interface WeatherSelectProps {
  label: string;
  icon?: ElementType;
  value: string;
  onChange: (v: string) => void;
  options: SelectOption[];
  placeholder?: string;
  error?: string;
}

export function WeatherSelect({
  label,
  icon: Icon,
  value,
  onChange,
  options,
  placeholder = 'Select level',
  error,
}: WeatherSelectProps) {
  const [open, setOpen] = useState(false);
  const [hovered, setHovered] = useState<number | null>(null);
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const handler = (e: MouseEvent) => {
      if (ref.current && !ref.current.contains(e.target as Node)) setOpen(false);
    };
    document.addEventListener('mousedown', handler);
    return () => document.removeEventListener('mousedown', handler);
  }, []);

  const selected = options.find((o) => o.value === value);

  /* colours matching the screenshot */
  const BG = 'rgba(255,255,255,0.13)';
  const BG_OPEN = 'rgba(255,255,255,0.18)';
  const BORDER = error
    ? '1px solid rgba(248,113,113,0.7)'
    : open
    ? '1px solid rgba(255,255,255,0.45)'
    : '1px solid rgba(255,255,255,0.22)';
  const TEXT = '#FFFFFF';
  const TEXT_DIM = 'rgba(255,255,255,0.55)';
  const ICON_CLR = open ? '#FFFFFF' : 'rgba(255,255,255,0.65)';

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 6, minWidth: 0 }}>
      <label
        style={{
          fontFamily: "'Inter',sans-serif",
          fontWeight: 400,
          fontSize: 13,
          color: TEXT,
          letterSpacing: '0.01em',
        }}
      >
        {label}
      </label>

      <div ref={ref} style={{ position: 'relative', width: '100%', minWidth: 0 }}>
        {/* Trigger */}
        <button
          type="button"
          onClick={() => setOpen((o) => !o)}
          style={{
            display: 'flex',
            alignItems: 'center',
            width: '100%',
            height: 44,
            background: open ? BG_OPEN : BG,
            border: BORDER,
            borderRadius: open ? '10px 10px 0 0' : 10,
            cursor: 'pointer',
            padding: Icon ? '0 36px 0 40px' : '0 36px 0 14px',
            boxSizing: 'border-box',
            outline: 'none',
            position: 'relative',
            transition: 'background 0.15s, border-color 0.15s, border-radius 0.12s',
            minWidth: 0,
          }}
        >
          {Icon && (
            <div
              aria-hidden
              style={{
                position: 'absolute',
                left: 13,
                top: '50%',
                transform: 'translateY(-50%)',
                color: ICON_CLR,
                display: 'flex',
                transition: 'color 0.15s',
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
              color: selected ? TEXT : TEXT_DIM,
              overflow: 'hidden',
              textOverflow: 'ellipsis',
              whiteSpace: 'nowrap',
              paddingRight: 4,
            }}
          >
            {selected ? selected.label : placeholder}
          </span>
          <div
            aria-hidden
            style={{
              position: 'absolute',
              right: 12,
              top: '50%',
              transform: `translateY(-50%) rotate(${open ? 180 : 0}deg)`,
              color: ICON_CLR,
              display: 'flex',
              flexShrink: 0,
              transition: 'transform 0.18s ease, color 0.15s',
            }}
          >
            <ChevronDown size={15} />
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
              zIndex: 50,
              background: 'rgba(160,70,10,0.97)',
              backdropFilter: 'blur(16px)',
              border: '1px solid rgba(255,255,255,0.22)',
              borderTop: 'none',
              borderRadius: '0 0 10px 10px',
              overflow: 'hidden',
              boxShadow: '0 12px 32px rgba(0,0,0,0.35)',
            }}
          >
            {options.map((opt, i) => {
              const isSel = opt.value === value;
              const isHov = hovered === i;
              return (
                <button
                  key={opt.value}
                  type="button"
                  onMouseEnter={() => setHovered(i)}
                  onMouseLeave={() => setHovered(null)}
                  onClick={() => {
                    onChange(opt.value);
                    setOpen(false);
                  }}
                  style={{
                    display: 'flex',
                    alignItems: 'center',
                    justifyContent: 'space-between',
                    width: '100%',
                    height: 40,
                    padding: '0 14px',
                    border: 'none',
                    cursor: 'pointer',
                    outline: 'none',
                    textAlign: 'left',
                    background: isSel
                      ? 'rgba(255,255,255,0.18)'
                      : isHov
                      ? 'rgba(255,255,255,0.10)'
                      : 'transparent',
                    transition: 'background 0.12s',
                  }}
                >
                  <span
                    style={{
                      fontFamily: "'Inter',sans-serif",
                      fontSize: 14,
                      fontWeight: isSel ? 600 : 400,
                      color: TEXT,
                    }}
                  >
                    {opt.label}
                  </span>
                  {isSel && <Check size={13} color="rgba(255,255,255,0.8)" />}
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
            color: 'rgba(248,113,113,0.9)',
            margin: 0,
          }}
        >
          {error}
        </p>
      )}
    </div>
  );
}
