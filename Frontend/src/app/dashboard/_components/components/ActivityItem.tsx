/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';

export type ActivityType = 'alert' | 'success' | 'info';

interface ActivityItemProps {
  icon: React.ElementType;
  accent: string;
  title: string;
  time: string;
  type: ActivityType;
}

const CHIP_MAP: Record<ActivityType, { bg: string; color: string; label: string }> = {
  alert: { bg: 'rgba(245,158,11,0.12)', color: '#f59e0b', label: 'Alert' },
  success: { bg: 'rgba(74,222,128,0.12)', color: '#4ade80', label: 'Success' },
  info: { bg: 'rgba(110,200,74,0.10)', color: '#6EC84A', label: 'Info' },
};

export function ActivityItem({ icon: Icon, accent, title, time, type }: ActivityItemProps) {
  const chip = CHIP_MAP[type];
  return (
    <div
      style={{
        display: 'flex',
        alignItems: 'flex-start',
        gap: 12,
        padding: '12px 0',
        borderBottom: '1px solid rgba(255,255,255,0.08)',
      }}
    >
      <div
        style={{
          width: 34,
          height: 34,
          borderRadius: 10,
          background: `${accent}18`,
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'center',
          flexShrink: 0,
          marginTop: 1,
        }}
      >
        <Icon size={15} color={accent} />
      </div>
      <div style={{ flex: 1, minWidth: 0 }}>
        <div
          style={{
            fontFamily: "'Inter', sans-serif",
            fontWeight: 500,
            fontSize: 13,
            color: DASHBOARD_THEME.textPrimary,
            lineHeight: '1.4',
          }}
        >
          {title}
        </div>
        <div
          style={{
            fontFamily: "'Inter', sans-serif",
            fontWeight: 400,
            fontSize: 11,
            color: DASHBOARD_THEME.textMuted,
            marginTop: 2,
          }}
        >
          {time}
        </div>
      </div>
      <div
        style={{
          background: chip.bg,
          color: chip.color,
          borderRadius: 20,
          padding: '3px 10px',
          fontFamily: "'Inter', sans-serif",
          fontWeight: 600,
          fontSize: 10,
          letterSpacing: '0.4px',
          flexShrink: 0,
        }}
      >
        {chip.label}
      </div>
    </div>
  );
}
