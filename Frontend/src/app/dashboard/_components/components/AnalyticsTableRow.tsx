/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';

interface TableRowProps {
  icon: React.ElementType;
  name: string;
  predictions: number;
  sharePct: number;
  accent: string;
  status: 'active' | 'unused';
}

export function AnalyticsTableRow({
  icon: Icon,
  name,
  predictions,
  sharePct,
  accent,
  status,
}: TableRowProps) {
  const isActive = status === 'active';
  return (
    <tr className="dash-table-row">
      <td style={{ padding: '14px 16px' }}>
        <div className="flex items-center gap-2.5">
          <div
            style={{
              width: 32,
              height: 32,
              borderRadius: 8,
              background: `${accent}18`,
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              flexShrink: 0,
            }}
          >
            <Icon size={14} color={accent} />
          </div>
          <span
            style={{
              fontFamily: "'Plus Jakarta Sans', sans-serif",
              fontWeight: 600,
              fontSize: 13,
              color: DASHBOARD_THEME.textPrimary,
            }}
          >
            {name}
          </span>
        </div>
      </td>
      <td
        style={{
          padding: '14px 16px',
          fontFamily: "'Inter', sans-serif",
          fontSize: 13,
          color: DASHBOARD_THEME.textSecondary,
        }}
      >
        {predictions.toLocaleString()}
      </td>
      <td style={{ padding: '14px 16px' }}>
        <div className="flex items-center gap-2">
          <div
            style={{
              flex: 1,
              maxWidth: 80,
              height: 5,
              borderRadius: 20,
              background: 'rgba(255,255,255,0.10)',
              overflow: 'hidden',
            }}
          >
            <div
              style={{
                height: '100%',
                width: `${sharePct}%`,
                borderRadius: 20,
                background: accent,
              }}
            />
          </div>
          <span
            style={{
              fontFamily: "'Inter', sans-serif",
              fontWeight: 600,
              fontSize: 12,
              color: accent,
              minWidth: 36,
            }}
          >
            {sharePct}%
          </span>
        </div>
      </td>
      <td style={{ padding: '14px 16px' }}>
        <div
          style={{
            display: 'inline-flex',
            alignItems: 'center',
            gap: 5,
            background: isActive ? 'rgba(74,222,128,0.10)' : 'rgba(148,163,184,0.12)',
            borderRadius: 20,
            padding: '4px 10px',
          }}
        >
          <div
            style={{
              width: 6,
              height: 6,
              borderRadius: '50%',
              background: isActive ? '#4ade80' : '#94a3b8',
            }}
          />
          <span
            style={{
              fontFamily: "'Inter', sans-serif",
              fontWeight: 600,
              fontSize: 11,
              color: isActive ? '#4ade80' : '#94a3b8',
              textTransform: 'capitalize',
            }}
          >
            {isActive ? 'In use' : 'No runs'}
          </span>
        </div>
      </td>
    </tr>
  );
}
