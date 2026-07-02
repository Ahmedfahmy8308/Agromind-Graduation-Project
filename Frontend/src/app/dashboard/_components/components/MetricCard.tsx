/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { motion } from 'framer-motion';
import { TrendingUp, TrendingDown, Minus } from 'lucide-react';
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';
import { Sparkline } from './Sparkline';

interface MetricCardProps {
  icon: React.ElementType;
  title: string;
  value: string;
  unit: string;
  change: number;
  data: number[];
  accent: string;
  grad: string;
  border: string;
  delay?: number;
}

export function MetricCard({
  icon: Icon,
  title,
  value,
  unit,
  change,
  data,
  accent,
  grad,
  border,
  delay = 0,
}: MetricCardProps) {
  const isUp = change > 0;
  const isFlat = change === 0;
  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.42, delay, ease: [0.22, 1, 0.36, 1] }}
      style={{
        background: DASHBOARD_THEME.cardBg,
        border: `1px solid ${border}`,
        borderRadius: 20,
        padding: '20px',
        boxShadow: DASHBOARD_THEME.cardShadow,
        backdropFilter: 'blur(12px)',
        flex: '1 1 200px',
        minWidth: 185,
        position: 'relative',
        overflow: 'hidden',
      }}
    >
      <div className="flex items-start justify-between">
        <div
          style={{
            width: 36,
            height: 36,
            borderRadius: 10,
            background: grad,
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            boxShadow: `0 4px 14px ${accent}40`,
          }}
        >
          <Icon size={16} color="#FFFFFF" />
        </div>
        <Sparkline data={data} accent={accent} />
      </div>
      <div style={{ marginTop: 10 }}>
        <div
          style={{
            fontFamily: "'Plus Jakarta Sans', sans-serif",
            fontWeight: 800,
            fontSize: 24,
            color: DASHBOARD_THEME.textPrimary,
            lineHeight: 1,
          }}
        >
          {value}
          <span
            style={{
              fontFamily: "'Inter', sans-serif",
              fontWeight: 400,
              fontSize: 13,
              color: DASHBOARD_THEME.textMuted,
              marginLeft: 4,
            }}
          >
            {unit}
          </span>
        </div>
        <div
          style={{
            fontFamily: "'Inter', sans-serif",
            fontWeight: 500,
            fontSize: 12,
            color: DASHBOARD_THEME.textSecondary,
            marginTop: 3,
            marginBottom: 8,
          }}
        >
          {title}
        </div>
        <div
          style={{
            display: 'flex',
            alignItems: 'center',
            gap: 4,
            background: isFlat
              ? 'rgba(148,163,160,0.1)'
              : isUp
              ? 'rgba(74,222,128,0.10)'
              : 'rgba(248,113,113,0.10)',
            borderRadius: 20,
            padding: '3px 8px',
            width: 'fit-content',
          }}
        >
          {isFlat ? (
            <Minus size={11} color="#94a3b8" />
          ) : isUp ? (
            <TrendingUp size={11} color="#4ade80" />
          ) : (
            <TrendingDown size={11} color="#f87171" />
          )}
          <span
            style={{
              fontFamily: "'Inter', sans-serif",
              fontWeight: 600,
              fontSize: 11,
              color: isFlat ? '#94a3b8' : isUp ? '#4ade80' : '#f87171',
            }}
          >
            {isFlat ? 'No change' : `${isUp ? '+' : ''}${change}% this week`}
          </span>
        </div>
      </div>
    </motion.div>
  );
}
