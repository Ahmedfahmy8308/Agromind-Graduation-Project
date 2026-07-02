/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { useState } from 'react';
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';

interface ProfileFieldProps {
  label: string;
  value: string;
  type?: string;
  icon: React.ElementType;
  onChange?: (v: string) => void;
  readOnly?: boolean;
}

export function ProfileField({
  label,
  value,
  type = 'text',
  icon: Icon,
  onChange,
  readOnly = false,
}: ProfileFieldProps) {
  const [focused, setFocused] = useState(false);
  return (
    <div className="flex flex-col gap-2">
      <label
        style={{
          fontFamily: "'Inter', sans-serif",
          fontWeight: 500,
          fontSize: 14,
          color: 'rgba(255,255,255,0.9)',
        }}
      >
        {label}
      </label>
      <div style={{ position: 'relative' }}>
        <div
          style={{
            position: 'absolute',
            left: 14,
            top: '50%',
            transform: 'translateY(-50%)',
            pointerEvents: 'none',
            color: focused ? '#6EC84A' : '#8FA898',
            display: 'flex',
          }}
        >
          <Icon size={16} />
        </div>
        <input
          type={type}
          value={value}
          readOnly={readOnly}
          onChange={(e) => onChange?.(e.target.value)}
          onFocus={() => setFocused(true)}
          onBlur={() => setFocused(false)}
          style={{
            width: '100%',
            height: 50,
            paddingLeft: 44,
            paddingRight: 16,
            background: '#0D2B1A',
            border: readOnly
              ? '1px solid rgba(255,255,255,0.06)'
              : focused
              ? '1px solid rgba(110,200,74,0.55)'
              : '1px solid rgba(255,255,255,0.10)',
            borderRadius: 12,
            outline: 'none',
            fontFamily: "'Inter', sans-serif",
            fontWeight: 400,
            fontSize: 16,
            color: DASHBOARD_THEME.textPrimary,
            caretColor: '#6EC84A',
            transition: 'border-color 0.2s',
            boxSizing: 'border-box',
          }}
        />
      </div>
    </div>
  );
}
