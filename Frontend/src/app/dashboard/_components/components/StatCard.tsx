/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { motion } from 'framer-motion';
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';

interface StatCardProps {
  label: string;
  value: string;
  sub: string;
  accent: string;
  grad: string;
  border: string;
  icon: React.ElementType;
  delay?: number;
}

export function StatCard({
  label,
  value,
  sub,
  accent,
  grad,
  border,
  icon: Icon,
  delay = 0,
}: StatCardProps) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 24 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.45, delay, ease: [0.22, 1, 0.36, 1] }}
      style={{
        background: DASHBOARD_THEME.cardBg,
        border: `1px solid ${border}`,
        borderRadius: 20,
        padding: '24px',
        boxShadow: DASHBOARD_THEME.cardShadow,
        backdropFilter: 'blur(12px)',
        position: 'relative',
        overflow: 'hidden',
        flex: '1 1 200px',
        minWidth: 180,
      }}
    >
      <div
        aria-hidden
        style={{
          position: 'absolute',
          top: -40,
          right: -40,
          width: 120,
          height: 120,
          borderRadius: '50%',
          background: `radial-gradient(circle, ${accent}22 0%, transparent 70%)`,
          pointerEvents: 'none',
        }}
      />
      <div
        style={{
          width: 44,
          height: 44,
          borderRadius: 14,
          background: grad,
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'center',
          marginBottom: 16,
          boxShadow: `0 6px 18px ${accent}40`,
        }}
      >
        <Icon size={20} color="#FFFFFF" />
      </div>
      <div
        style={{
          fontFamily: "'Plus Jakarta Sans', sans-serif",
          fontWeight: 700,
          fontSize: 28,
          color: DASHBOARD_THEME.textPrimary,
          lineHeight: 1,
          marginBottom: 4,
        }}
      >
        {value}
      </div>
      <div
        style={{
          fontFamily: "'Inter', sans-serif",
          fontWeight: 600,
          fontSize: 13,
          color: DASHBOARD_THEME.textPrimary,
          marginBottom: 2,
        }}
      >
        {label}
      </div>
      <div
        style={{
          fontFamily: "'Inter', sans-serif",
          fontWeight: 400,
          fontSize: 11,
          color: DASHBOARD_THEME.textMuted,
        }}
      >
        {sub}
      </div>
    </motion.div>
  );
}
