/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useEffect, useMemo, useState } from 'react';
import Link from 'next/link';
import { motion } from 'framer-motion';
import { Wheat, Fish, BrainCircuit, MessageSquare, Star, Loader2 } from 'lucide-react';
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';
import { StatCard } from './components/StatCard';
import { MiniBarChart } from './components/MiniBarChart';
import { getFarmerStats } from '@/lib/api/Farmers';
import { getCurrentUser } from '@/lib/api/Auth';
import type { FarmerStats } from '@/lib/types/Farmers';

function greetingForHour(h: number): string {
  if (h < 12) return 'Good morning';
  if (h < 17) return 'Good afternoon';
  return 'Good evening';
}

export default function DashboardOverview() {
  const [stats, setStats] = useState<FarmerStats | null>(null);
  const [firstName, setFirstName] = useState<string>('');
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let cancelled = false;
    (async () => {
      setLoading(true);
      setError(null);
      try {
        const [s, user] = await Promise.all([getFarmerStats(), getCurrentUser()]);
        if (!cancelled) {
          setStats(s);
          setFirstName(user.firstName?.trim() || 'there');
        }
      } catch (e: unknown) {
        if (!cancelled) {
          setError(e instanceof Error ? e.message : 'Could not load dashboard data.');
        }
      } finally {
        if (!cancelled) setLoading(false);
      }
    })();
    return () => {
      cancelled = true;
    };
  }, []);

  const chartModules = useMemo(() => {
    if (!stats) return [0, 0, 0, 0];
    return [
      stats.agriculturePredictions,
      stats.aquaculturePredictions,
      stats.weatherPredictions,
      stats.energyPredictions,
    ];
  }, [stats]);

  const shareRows = useMemo(() => {
    if (!stats) return [];
    const total = stats.totalPredictions;
    const rows = [
      {
        label: 'Agriculture',
        pct: total > 0 ? Math.round((stats.agriculturePredictions / total) * 100) : 0,
        accent: '#6EC84A',
      },
      {
        label: 'Aquaculture',
        pct: total > 0 ? Math.round((stats.aquaculturePredictions / total) * 100) : 0,
        accent: '#7AD2D2',
      },
      {
        label: 'Weather',
        pct: total > 0 ? Math.round((stats.weatherPredictions / total) * 100) : 0,
        accent: '#EDA268',
      },
      {
        label: 'Energy',
        pct: total > 0 ? Math.round((stats.energyPredictions / total) * 100) : 0,
        accent: '#C5A787',
      },
    ];
    return rows;
  }, [stats]);

  const hour = typeof window !== 'undefined' ? new Date().getHours() : 12;
  const greet = greetingForHour(hour);

  if (loading) {
    return (
      <div
        className="flex flex-col items-center justify-center gap-3 py-24"
        style={{ color: DASHBOARD_THEME.textMuted }}
      >
        <Loader2 className="animate-spin" size={28} />
        <span style={{ fontFamily: "'Inter', sans-serif", fontSize: 14 }}>
          Loading your dashboard…
        </span>
      </div>
    );
  }

  if (error || !stats) {
    return (
      <p style={{ fontFamily: "'Inter', sans-serif", fontSize: 14, color: '#F87171' }}>
        {error ?? 'Unable to load statistics.'}
      </p>
    );
  }

  const statCards = [
    {
      icon: BrainCircuit,
      label: 'Total predictions',
      value: String(stats.totalPredictions),
      sub: 'Runs recorded across all AI modules',
      accent: '#6EC84A',
      grad: DASHBOARD_THEME.agriculture.grad,
      border: DASHBOARD_THEME.agriculture.border,
      delay: 0.05,
    },
    {
      icon: MessageSquare,
      label: 'LLM conversations',
      value: String(stats.conversations),
      sub: 'Saved chat threads',
      accent: '#EDA268',
      grad: DASHBOARD_THEME.weather.grad,
      border: DASHBOARD_THEME.weather.border,
      delay: 0.1,
    },
    {
      icon: Wheat,
      label: 'Agriculture',
      value: String(stats.agriculturePredictions),
      sub: 'Crop & soil related runs',
      accent: '#7AD2D2',
      grad: DASHBOARD_THEME.aquaculture.grad,
      border: DASHBOARD_THEME.aquaculture.border,
      delay: 0.15,
    },
    {
      icon: Fish,
      label: 'Aquaculture',
      value: String(stats.aquaculturePredictions),
      sub: 'Fish & water quality runs',
      accent: '#C5A787',
      grad: DASHBOARD_THEME.energy.grad,
      border: DASHBOARD_THEME.energy.border,
      delay: 0.2,
    },
  ];

  return (
    <div className="flex flex-col gap-7">
      <motion.div
        initial={{ opacity: 0, y: -12 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.4 }}
      >
        <div className="flex items-start justify-between flex-wrap gap-3">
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
              {greet}, {firstName}
            </h1>
            <p
              style={{
                fontFamily: "'Inter', sans-serif",
                fontSize: 14,
                color: DASHBOARD_THEME.textSecondary,
                marginTop: 6,
              }}
            >
              Your usage from the AgroMind API — numbers update as you run models and chats.
            </p>
          </div>
          <div
            className="flex items-center gap-1.5 rounded-full px-3.5 py-1.5"
            style={{
              background: 'rgba(110,200,74,0.10)',
              border: '1px solid rgba(110,200,74,0.20)',
            }}
          >
            <div
              style={{
                width: 7,
                height: 7,
                borderRadius: '50%',
                background: '#4ade80',
                boxShadow: '0 0 8px #4ade8088',
              }}
            />
            <span
              style={{
                fontFamily: "'Inter', sans-serif",
                fontWeight: 600,
                fontSize: 12,
                color: '#6EC84A',
              }}
            >
              Connected to backend
            </span>
          </div>
        </div>
      </motion.div>

      <div className="flex flex-wrap gap-4 dash-stats-grid">
        {statCards.map((c) => (
          <StatCard key={c.label} {...c} />
        ))}
      </div>

      <div className="flex gap-5 flex-wrap">
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.45, delay: 0.45 }}
          style={{
            flex: '2 1 360px',
            background: DASHBOARD_THEME.cardBg,
            border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
            borderRadius: 20,
            padding: '24px',
            boxShadow: DASHBOARD_THEME.cardShadow,
            backdropFilter: 'blur(12px)',
          }}
        >
          <div className="flex items-center justify-between mb-1">
            <h3
              style={{
                fontFamily: "'Plus Jakarta Sans', sans-serif",
                fontWeight: 700,
                fontSize: 15,
                color: DASHBOARD_THEME.textPrimary,
                margin: 0,
              }}
            >
              Module mix
            </h3>
            <Link
              href="/chat"
              style={{
                fontFamily: "'Inter', sans-serif",
                fontWeight: 600,
                fontSize: 12,
                color: '#6EC84A',
              }}
            >
              Open AI chat
            </Link>
          </div>
          <p
            style={{
              fontFamily: "'Inter', sans-serif",
              fontSize: 12,
              color: DASHBOARD_THEME.textMuted,
              marginBottom: 16,
            }}
          >
            Share of your recorded predictions by domain.
          </p>
          {shareRows.map(({ label, pct, accent }) => (
            <div key={label} style={{ marginBottom: 10 }}>
              <div className="flex justify-between mb-1">
                <span
                  style={{
                    fontFamily: "'Inter', sans-serif",
                    fontSize: 12,
                    color: DASHBOARD_THEME.textSecondary,
                  }}
                >
                  {label}
                </span>
                <span
                  style={{
                    fontFamily: "'Inter', sans-serif",
                    fontWeight: 600,
                    fontSize: 12,
                    color: accent,
                  }}
                >
                  {pct}%
                </span>
              </div>
              <div
                style={{
                  height: 6,
                  borderRadius: 20,
                  background: 'rgba(255,255,255,0.10)',
                  overflow: 'hidden',
                }}
              >
                <motion.div
                  initial={{ width: 0 }}
                  animate={{ width: `${pct}%` }}
                  transition={{ duration: 0.8, delay: 0.2, ease: 'easeOut' }}
                  style={{ height: '100%', borderRadius: 20, background: accent }}
                />
              </div>
            </div>
          ))}
        </motion.div>

        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.45, delay: 0.5 }}
          className="flex flex-col gap-4"
          style={{ flex: '1 1 260px' }}
        >
          <div
            style={{
              background: DASHBOARD_THEME.cardBg,
              border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
              borderRadius: 20,
              padding: '20px',
              boxShadow: DASHBOARD_THEME.cardShadow,
              backdropFilter: 'blur(12px)',
              flex: 1,
            }}
          >
            <div
              style={{
                fontFamily: "'Plus Jakarta Sans', sans-serif",
                fontWeight: 700,
                fontSize: 13,
                color: DASHBOARD_THEME.textPrimary,
              }}
            >
              Predictions by module
            </div>
            <div
              style={{
                fontFamily: "'Plus Jakarta Sans', sans-serif",
                fontWeight: 800,
                fontSize: 22,
                color: '#6EC84A',
                lineHeight: 1.2,
                marginTop: 4,
                marginBottom: 12,
              }}
            >
              Agr · Aqua · Wx · En
            </div>
            <MiniBarChart data={chartModules} accent="#6EC84A" />
            <div className="flex justify-between mt-1.5">
              {['Ag', 'Aq', 'Wx', 'En'].map((d, i) => (
                <span
                  key={i}
                  style={{
                    fontFamily: "'Inter', sans-serif",
                    fontSize: 10,
                    color: DASHBOARD_THEME.textMuted,
                    flex: 1,
                    textAlign: 'center',
                  }}
                >
                  {d}
                </span>
              ))}
            </div>
          </div>

          <div
            style={{
              background: DASHBOARD_THEME.agriculture.grad,
              borderRadius: 20,
              padding: '20px',
              boxShadow: `0 8px 24px ${DASHBOARD_THEME.agriculture.shadow}`,
            }}
          >
            <div className="flex items-center gap-1.5 mb-2">
              <Star size={15} color="#FFFFFF" fill="#FFFFFF" />
              <span
                style={{
                  fontFamily: "'Plus Jakarta Sans', sans-serif",
                  fontWeight: 700,
                  fontSize: 14,
                  color: '#FFFFFF',
                }}
              >
                Weather &amp; energy
              </span>
            </div>
            <p
              style={{
                fontFamily: "'Inter', sans-serif",
                fontWeight: 400,
                fontSize: 12,
                color: 'rgba(255,255,255,0.85)',
                lineHeight: '1.6',
                margin: 0,
              }}
            >
              Weather: {stats.weatherPredictions} runs · Energy: {stats.energyPredictions} runs.
              Open a themed assistant from{' '}
              <Link
                href="/chat"
                style={{ color: '#FFFFFF', fontWeight: 600, textDecoration: 'underline' }}
              >
                AI Chat
              </Link>
              .
            </p>
          </div>
        </motion.div>
      </div>

      <style>{`
        @media (max-width: 640px) {
          .dash-stats-grid > * { flex: 1 1 calc(50% - 8px) !important; min-width: 140px !important; }
        }
      `}</style>
    </div>
  );
}
