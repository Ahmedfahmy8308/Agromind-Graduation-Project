/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { motion } from 'framer-motion';
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';

interface ProfileSectionProps {
  title: string;
  subtitle?: string;
  icon: React.ElementType;
  accent: string;
  children: React.ReactNode;
  delay?: number;
}

export function ProfileSection({
  title,
  subtitle,
  icon: Icon,
  accent,
  children,
  delay = 0,
}: ProfileSectionProps) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.42, delay, ease: [0.22, 1, 0.36, 1] }}
      style={{
        background: DASHBOARD_THEME.cardBg,
        border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
        borderRadius: 20,
        padding: '24px',
        boxShadow: DASHBOARD_THEME.cardShadow,
        backdropFilter: 'blur(12px)',
      }}
    >
      <div className="flex items-center gap-2.5 mb-5">
        <div
          style={{
            width: 36,
            height: 36,
            borderRadius: 10,
            background: `${accent}18`,
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
          }}
        >
          <Icon size={16} color={accent} />
        </div>
        <div>
          <div
            style={{
              fontFamily: "'Plus Jakarta Sans', sans-serif",
              fontWeight: 700,
              fontSize: 15,
              color: DASHBOARD_THEME.textPrimary,
            }}
          >
            {title}
          </div>
          {subtitle && (
            <div
              style={{
                fontFamily: "'Inter', sans-serif",
                fontWeight: 400,
                fontSize: 12,
                color: DASHBOARD_THEME.textMuted,
              }}
            >
              {subtitle}
            </div>
          )}
        </div>
      </div>
      {children}
    </motion.div>
  );
}
