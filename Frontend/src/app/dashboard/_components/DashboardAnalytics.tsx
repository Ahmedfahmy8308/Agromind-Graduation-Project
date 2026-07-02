/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useEffect, useMemo, useState } from 'react';
import { motion } from 'framer-motion';
import { Wheat, Fish, Cloud, Zap, Loader2 } from 'lucide-react';
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';
import { MetricCard } from './components/MetricCard';
import { BarChart } from './components/BarChart';
import { AnalyticsTableRow } from './components/AnalyticsTableRow';
import { getFarmerStats } from '@/lib/api/Farmers';
import type { FarmerStats } from '@/lib/types/Farmers';

const MODULE_META = [
  {
    key: 'agriculturePredictions' as const,
    name: 'Agriculture',
    icon: Wheat,
    theme: DASHBOARD_THEME.agriculture,
  },
  {
    key: 'aquaculturePredictions' as const,
    name: 'Aquaculture',
    icon: Fish,
    theme: DASHBOARD_THEME.aquaculture,
  },
  {
    key: 'weatherPredictions' as const,
    name: 'Weather',
    icon: Cloud,
    theme: DASHBOARD_THEME.weather,
  },
  { key: 'energyPredictions' as const, name: 'Energy', icon: Zap, theme: DASHBOARD_THEME.energy },
];

export default function DashboardAnalytics() {
  const [stats, setStats] = useState<FarmerStats | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let cancelled = false;
    (async () => {
      setLoading(true);
      setError(null);
      try {
        const s = await getFarmerStats();
        if (!cancelled) setStats(s);
      } catch (e: unknown) {
        if (!cancelled) setError(e instanceof Error ? e.message : 'Could not load analytics.');
      } finally {
        if (!cancelled) setLoading(false);
      }
    })();
    return () => {
      cancelled = true;
    };
  }, []);

  const barLabels = useMemo(() => MODULE_META.map((m) => m.name.slice(0, 3)), []);

  const barDataset = useMemo(() => {
    if (!stats) return [{ label: 'Predictions', data: [0, 0, 0, 0], accent: '#6EC84A' }];
    const data = MODULE_META.map((m) => stats[m.key]);
    return [{ label: 'Predictions', data, accent: '#6EC84A' }];
  }, [stats]);

  const tableRows = useMemo(() => {
    if (!stats) return [];
    const total = stats.totalPredictions;
    return MODULE_META.map((m) => {
      const n = stats[m.key];
      const share = total > 0 ? Math.round((n / total) * 100) : 0;
      return {
        icon: m.icon,
        name: m.name,
        predictions: n,
        sharePct: share,
        accent: m.theme.accent,
        status: n > 0 ? ('active' as const) : ('unused' as const),
      };
    });
  }, [stats]);

  const metricCards = useMemo(() => {
    if (!stats) return [];
    return MODULE_META.map((m, i) => ({
      icon: m.icon,
      title: `${m.name} predictions`,
      value: String(stats[m.key]),
      unit: 'runs',
      change: 0,
      data: Array(7).fill(stats[m.key]),
      accent: m.theme.accent,
      grad: m.theme.grad,
      border: m.theme.border,
      delay: 0.06 + i * 0.05,
    }));
  }, [stats]);

  if (loading) {
    return (
      <div
        className="flex flex-col items-center justify-center gap-3 py-24"
        style={{ color: DASHBOARD_THEME.textMuted }}
      >
        <Loader2 className="animate-spin" size={28} />
        <span style={{ fontFamily: "'Inter', sans-serif", fontSize: 14 }}>Loading analytics…</span>
      </div>
    );
  }

  if (error || !stats) {
    return (
      <p style={{ fontFamily: "'Inter', sans-serif", fontSize: 14, color: '#F87171' }}>
        {error ?? 'Unable to load analytics.'}
      </p>
    );
  }

  return (
    <div className="flex flex-col gap-7">
      <motion.div
        initial={{ opacity: 0, y: -12 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.4 }}
        className="flex items-start justify-between flex-wrap gap-3"
      >
        <div>
          <h1
            style={{
              fontFamily: "'Plus Jakarta Sans', sans-serif",
              fontWeight: 800,
              fontSize: 'clamp(22px,3vw,30px)',
              color: DASHBOARD_THEME.textPrimary,
              margin: 0,
            }}
          >
            Analytics
          </h1>
          <p
            style={{
              fontFamily: "'Inter', sans-serif",
              fontSize: 14,
              color: DASHBOARD_THEME.textSecondary,
              marginTop: 6,
            }}
          >
            Totals from your account — same source as the overview page.
          </p>
        </div>
      </motion.div>

      <div className="flex flex-wrap gap-4 dash-analytics-cards">
        {metricCards.map((c) => (
          <MetricCard key={c.title} {...c} />
        ))}
      </div>

      <motion.div
        initial={{ opacity: 0, y: 16 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.42 }}
        style={{
          background: DASHBOARD_THEME.cardBg,
          border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
          borderRadius: 20,
          padding: '24px',
          boxShadow: DASHBOARD_THEME.cardShadow,
          backdropFilter: 'blur(12px)',
        }}
      >
        <div className="flex items-start justify-between flex-wrap gap-3 mb-5">
          <div>
            <h3
              style={{
                fontFamily: "'Plus Jakarta Sans', sans-serif",
                fontWeight: 700,
                fontSize: 15,
                color: DASHBOARD_THEME.textPrimary,
                margin: 0,
              }}
            >
              Predictions by module
            </h3>
            <p
              style={{
                fontFamily: "'Inter', sans-serif",
                fontSize: 12,
                color: DASHBOARD_THEME.textMuted,
                marginTop: 4,
              }}
            >
              Recorded model runs per domain (all time)
            </p>
          </div>
        </div>
        <BarChart labels={barLabels} datasets={barDataset} height={180} />
      </motion.div>

      <motion.div
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.44, delay: 0.2 }}
        style={{
          background: DASHBOARD_THEME.cardBg,
          border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
          borderRadius: 20,
          boxShadow: DASHBOARD_THEME.cardShadow,
          backdropFilter: 'blur(12px)',
          overflow: 'hidden',
        }}
      >
        <div style={{ padding: '20px 24px 16px' }}>
          <h3
            style={{
              fontFamily: "'Plus Jakarta Sans', sans-serif",
              fontWeight: 700,
              fontSize: 15,
              color: DASHBOARD_THEME.textPrimary,
              margin: 0,
            }}
          >
            Usage summary
          </h3>
          <p
            style={{
              fontFamily: "'Inter', sans-serif",
              fontSize: 12,
              color: DASHBOARD_THEME.textMuted,
              marginTop: 4,
            }}
          >
            Predictions recorded · LLM chats: {stats.conversations}
          </p>
        </div>
        <div style={{ overflowX: 'auto' }}>
          <table style={{ width: '100%', borderCollapse: 'collapse', minWidth: 480 }}>
            <thead>
              <tr
                style={{
                  borderBottom: '1px solid rgba(255,255,255,0.07)',
                  background: 'rgba(255,255,255,0.04)',
                }}
              >
                {['Module', 'Predictions', 'Share', 'Status'].map((h) => (
                  <th
                    key={h}
                    style={{
                      padding: '10px 16px',
                      textAlign: 'left',
                      fontFamily: "'Inter', sans-serif",
                      fontWeight: 600,
                      fontSize: 11,
                      color: DASHBOARD_THEME.textMuted,
                      letterSpacing: '0.5px',
                      textTransform: 'uppercase',
                    }}
                  >
                    {h}
                  </th>
                ))}
              </tr>
            </thead>
            <tbody>
              {tableRows.map((row) => (
                <AnalyticsTableRow key={row.name} {...row} />
              ))}
            </tbody>
          </table>
        </div>
      </motion.div>
    </div>
  );
}
