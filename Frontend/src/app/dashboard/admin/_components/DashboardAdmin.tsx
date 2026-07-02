/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useEffect, useState } from 'react';
import {
  Users,
  BrainCircuit,
  MessageSquare,
  Image as ImageIcon,
  Search,
  CheckCircle,
  XCircle,
  BarChart,
  UserCheck,
  UserMinus,
  Info,
  X,
  Loader2,
} from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';
import {
  getAdminDashboardStats,
  getUsersList,
  getUserStats,
  toggleUserActive,
  type AdminDashboardStats,
  type AdminUserSummary,
  type UserStatsResponse,
} from '@/lib/api/Admin';
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';
import { formatDateTime } from '@/lib/utils/format';

/* ── UI Components ────────────────────────────────────────── */

function StatCard({
  title,
  value,
  subtext,
  icon: Icon,
  grad,
  shadow,
}: {
  title: string;
  value: string | number;
  subtext?: string;
  icon: React.ComponentType<{ size?: number; className?: string }>;
  grad: string;
  shadow: string;
}) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.4 }}
      style={{
        background: DASHBOARD_THEME.cardBg,
        border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
        borderRadius: 20,
        padding: '24px 28px',
        boxShadow: DASHBOARD_THEME.cardShadow,
        display: 'flex',
        alignItems: 'center',
        justifyContent: 'space-between',
        position: 'relative',
        overflow: 'hidden',
      }}
    >
      <div style={{ flex: 1, zIndex: 2 }}>
        <span
          style={{
            fontFamily: "'Plus Jakarta Sans', sans-serif",
            fontSize: 12,
            fontWeight: 700,
            letterSpacing: '0.08em',
            textTransform: 'uppercase',
            color: DASHBOARD_THEME.textMuted,
            display: 'block',
            marginBottom: 8,
          }}
        >
          {title}
        </span>
        <span
          style={{
            fontFamily: "'Inter', sans-serif",
            fontSize: 36,
            fontWeight: 800,
            color: '#FFFFFF',
            lineHeight: 1.1,
          }}
        >
          {value}
        </span>
        {subtext && (
          <span
            style={{
              fontFamily: "'Inter', sans-serif",
              fontSize: 12,
              color: DASHBOARD_THEME.textSecondary,
              display: 'block',
              marginTop: 6,
            }}
          >
            {subtext}
          </span>
        )}
      </div>
      <div
        style={{
          width: 56,
          height: 56,
          borderRadius: 16,
          background: grad,
          boxShadow: `0 8px 20px ${shadow}`,
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'center',
          color: '#FFFFFF',
          zIndex: 2,
        }}
      >
        <Icon size={24} />
      </div>
    </motion.div>
  );
}

export default function DashboardAdmin() {
  const [stats, setStats] = useState<AdminDashboardStats | null>(null);
  const [users, setUsers] = useState<AdminUserSummary[]>([]);
  const [page, setPage] = useState(1);
  const [totalUsers, setTotalUsers] = useState(0);
  const [searchTerm, setSearchTerm] = useState('');
  const [loadingStats, setLoadingStats] = useState(true);
  const [loadingUsers, setLoadingUsers] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [selectedUserStats, setSelectedUserStats] = useState<UserStatsResponse | null>(null);
  const [loadingUserStats, setLoadingUserStats] = useState(false);
  const [togglingUserId, setTogglingUserId] = useState<string | null>(null);

  const pageSize = 5;

  const loadDashboardData = async () => {
    try {
      setLoadingStats(true);
      setError(null);
      const data = await getAdminDashboardStats();
      setStats(data);
    } catch (err: unknown) {
      setError(err instanceof Error ? err.message : 'Could not fetch admin statistics');
    } finally {
      setLoadingStats(false);
    }
  };

  const loadUsers = async (pageNo: number, term: string) => {
    try {
      setLoadingUsers(true);
      const data = await getUsersList(pageNo, pageSize, term);
      setUsers(data.items);
      setTotalUsers(data.totalCount);
    } catch (err: unknown) {
      console.error('Error fetching users list:', err);
    } finally {
      setLoadingUsers(false);
    }
  };

  useEffect(() => {
    void loadDashboardData();
  }, []);

  useEffect(() => {
    const timeout = setTimeout(() => {
      void loadUsers(page, searchTerm);
    }, 400);
    return () => clearTimeout(timeout);
  }, [page, searchTerm]);

  const handleToggleActive = async (userId: string) => {
    try {
      setTogglingUserId(userId);
      const res = await toggleUserActive(userId);
      setUsers((prev) =>
        prev.map((u) => (u.id === userId ? { ...u, isActive: res.isActive } : u)),
      );
      // Reload stats to reflect current active count if needed
      void loadDashboardData();
    } catch (err: unknown) {
      alert(err instanceof Error ? err.message : 'Failed to toggle user status');
    } finally {
      setTogglingUserId(null);
    }
  };

  const handleInspectUser = async (userId: string) => {
    try {
      setLoadingUserStats(true);
      const res = await getUserStats(userId);
      setSelectedUserStats(res);
    } catch (err: unknown) {
      alert(err instanceof Error ? err.message : 'Failed to fetch user stats');
    } finally {
      setLoadingUserStats(false);
    }
  };

  if (loadingStats && !stats) {
    return (
      <div
        style={{
          display: 'flex',
          flexDirection: 'column',
          alignItems: 'center',
          justifyContent: 'center',
          height: '60vh',
          gap: 12,
        }}
      >
        <Loader2 className="animate-spin" size={32} style={{ color: '#6EC84A' }} />
        <span style={{ color: DASHBOARD_THEME.textMuted, fontSize: 14 }}>
          Loading system diagnostics…
        </span>
      </div>
    );
  }

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 32 }}>
      {/* Header */}
      <div>
        <h1
          style={{
            fontFamily: "'Plus Jakarta Sans', sans-serif",
            fontSize: '28px',
            fontWeight: 800,
            color: DASHBOARD_THEME.textPrimary,
            marginBottom: 6,
          }}
        >
          Admin Control Panel
        </h1>
        <p style={{ margin: 0, fontSize: 14, color: DASHBOARD_THEME.textMuted }}>
          Review global system analytics, usage trends, and manage user accounts.
        </p>
      </div>

      {error && (
        <div
          style={{
            background: 'rgba(239, 83, 80, 0.1)',
            border: '1px solid rgba(239, 83, 80, 0.25)',
            borderRadius: 14,
            padding: 16,
            color: '#EF5350',
            fontSize: 13,
          }}
        >
          {error}
        </div>
      )}

      {/* Grid Overview */}
      {stats && (
        <div
          style={{
            display: 'grid',
            gridTemplateColumns: 'repeat(auto-fit, minmax(230px, 1fr))',
            gap: 20,
          }}
        >
          <StatCard
            title="Total Users"
            value={stats.users.totalUsers}
            subtext={`${stats.users.totalRegularUsers} Standard / ${stats.users.totalAdmins} Admins`}
            icon={Users}
            grad="linear-gradient(135deg, #42A5F5, #1565C0)"
            shadow="rgba(21, 101, 192, 0.4)"
          />
          <StatCard
            title="AI Predictions"
            value={stats.predictions.total}
            subtext="Global runs count"
            icon={BrainCircuit}
            grad="linear-gradient(135deg, #6EC84A, #3A8C2F)"
            shadow="rgba(58, 140, 47, 0.4)"
          />
          <StatCard
            title="Images Uploaded"
            value={stats.images.totalImages}
            subtext="Computer vision analyses"
            icon={ImageIcon}
            grad="linear-gradient(135deg, #AB47BC, #6A1B9A)"
            shadow="rgba(106, 27, 154, 0.4)"
          />
          <StatCard
            title="Total Messages"
            value={stats.llm.totalMessages}
            subtext={`${stats.llm.totalConversations} active chat threads`}
            icon={MessageSquare}
            grad="linear-gradient(135deg, #FFA726, #EF6C00)"
            shadow="rgba(239, 108, 0, 0.4)"
          />
        </div>
      )}

      {/* Model Breakdowns */}
      {stats && (
        <motion.div
          initial={{ opacity: 0, y: 15 }}
          animate={{ opacity: 1, y: 0 }}
          style={{
            background: DASHBOARD_THEME.cardBg,
            border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
            borderRadius: 20,
            padding: 24,
            boxShadow: DASHBOARD_THEME.cardShadow,
          }}
        >
          <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 20 }}>
            <BarChart size={18} style={{ color: '#6EC84A' }} />
            <h2
              style={{
                fontFamily: "'Plus Jakarta Sans', sans-serif",
                fontSize: 16,
                fontWeight: 700,
                color: DASHBOARD_THEME.textPrimary,
                margin: 0,
              }}
            >
              Model Prediction Activity
            </h2>
          </div>

          <div
            style={{
              display: 'grid',
              gridTemplateColumns: 'repeat(auto-fit, minmax(200px, 1fr))',
              gap: 24,
            }}
          >
            {/* Agriculture */}
            <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
              <span style={{ fontSize: 13, fontWeight: 700, color: '#6EC84A' }}>Agriculture</span>
              <div
                style={{
                  display: 'flex',
                  flexDirection: 'column',
                  gap: 8,
                  background: 'rgba(0,0,0,0.15)',
                  padding: 12,
                  borderRadius: 12,
                }}
              >
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Crop Disease:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.agriculture.breakdown.cropDisease}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Recommendation:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.agriculture.breakdown.cropRecommendation}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Yield Forecast:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.agriculture.breakdown.cropYield}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Fertilizer Optimization:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.agriculture.breakdown.fertilizer}
                  </span>
                </div>
              </div>
            </div>

            {/* Aquaculture */}
            <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
              <span style={{ fontSize: 13, fontWeight: 700, color: '#7AD2D2' }}>Aquaculture</span>
              <div
                style={{
                  display: 'flex',
                  flexDirection: 'column',
                  gap: 8,
                  background: 'rgba(0,0,0,0.15)',
                  padding: 12,
                  borderRadius: 12,
                }}
              >
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Fish / Shrimp Disease:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.aquaculture.breakdown.fishDisease +
                      stats.predictions.aquaculture.breakdown.shrimpDisease}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Water Quality:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.aquaculture.breakdown.waterQuality}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Fish / Shrimp Stocking:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.aquaculture.breakdown.fishStock +
                      stats.predictions.aquaculture.breakdown.shrimpStock}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Fish Growth Weight:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.aquaculture.breakdown.fishGrowth}
                  </span>
                </div>
              </div>
            </div>

            {/* Weather */}
            <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
              <span style={{ fontSize: 13, fontWeight: 700, color: '#FF750B' }}>Weather</span>
              <div
                style={{
                  display: 'flex',
                  flexDirection: 'column',
                  gap: 8,
                  background: 'rgba(0,0,0,0.15)',
                  padding: 12,
                  borderRadius: 12,
                }}
              >
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Short-term Forecast:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.weather.breakdown.shortTerm}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Flood Probability:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.weather.breakdown.flood}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Rainfall Intensity:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.weather.breakdown.rainfall}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Drought Risk Index:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.weather.breakdown.drought}
                  </span>
                </div>
              </div>
            </div>

            {/* Energy */}
            <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
              <span style={{ fontSize: 13, fontWeight: 700, color: '#BC9A7E' }}>Energy</span>
              <div
                style={{
                  display: 'flex',
                  flexDirection: 'column',
                  gap: 8,
                  background: 'rgba(0,0,0,0.15)',
                  padding: 12,
                  borderRadius: 12,
                }}
              >
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Solar Power Forecast:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.energy.breakdown.solarForecast}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 12 }}>
                  <span style={{ color: DASHBOARD_THEME.textMuted }}>Consumption Meter:</span>
                  <span style={{ color: '#FFF', fontWeight: 600 }}>
                    {stats.predictions.energy.breakdown.energyConsumption}
                  </span>
                </div>
              </div>
            </div>
          </div>
        </motion.div>
      )}

      {/* User Management Section */}
      <div
        style={{
          background: DASHBOARD_THEME.cardBg,
          border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
          borderRadius: 20,
          padding: 24,
          boxShadow: DASHBOARD_THEME.cardShadow,
        }}
      >
        <div
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
            marginBottom: 20,
            flexWrap: 'wrap',
            gap: 16,
          }}
        >
          <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
            <Users size={18} style={{ color: '#6EC84A' }} />
            <h2
              style={{
                fontFamily: "'Plus Jakarta Sans', sans-serif",
                fontSize: 16,
                fontWeight: 700,
                color: DASHBOARD_THEME.textPrimary,
                margin: 0,
              }}
            >
              User Directory
            </h2>
          </div>

          {/* Search Box */}
          <div style={{ position: 'relative', width: '100%', maxWidth: 320 }}>
            <div
              style={{
                position: 'absolute',
                left: 12,
                top: '50%',
                transform: 'translateY(-50%)',
                color: DASHBOARD_THEME.textMuted,
              }}
            >
              <Search size={16} />
            </div>
            <input
              type="text"
              placeholder="Search user name, email or phone…"
              value={searchTerm}
              onChange={(e) => {
                setSearchTerm(e.target.value);
                setPage(1);
              }}
              style={{
                width: '100%',
                height: 40,
                background: 'rgba(255, 255, 255, 0.04)',
                border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
                borderRadius: 10,
                paddingLeft: 38,
                paddingRight: 12,
                color: '#FFF',
                fontSize: 13,
                outline: 'none',
              }}
            />
          </div>
        </div>

        {/* Users Table */}
        <div style={{ overflowX: 'auto' }}>
          <table style={{ width: '100%', borderCollapse: 'collapse', minWidth: 600 }}>
            <thead>
              <tr
                style={{
                  borderBottom: `1px solid ${DASHBOARD_THEME.cardBorder}`,
                  textAlign: 'left',
                }}
              >
                <th style={{ padding: 12, fontSize: 11, color: DASHBOARD_THEME.textMuted }}>
                  Name
                </th>
                <th style={{ padding: 12, fontSize: 11, color: DASHBOARD_THEME.textMuted }}>
                  Email
                </th>
                <th style={{ padding: 12, fontSize: 11, color: DASHBOARD_THEME.textMuted }}>
                  Role
                </th>
                <th style={{ padding: 12, fontSize: 11, color: DASHBOARD_THEME.textMuted }}>
                  Status
                </th>
                <th style={{ padding: 12, fontSize: 11, color: DASHBOARD_THEME.textMuted }}>
                  Registered
                </th>
                <th
                  style={{
                    padding: 12,
                    fontSize: 11,
                    color: DASHBOARD_THEME.textMuted,
                    textAlign: 'center',
                  }}
                >
                  Actions
                </th>
              </tr>
            </thead>
            <tbody>
              {loadingUsers ? (
                <tr>
                  <td colSpan={6} style={{ padding: '24px 0', textAlign: 'center' }}>
                    <Loader2
                      className="animate-spin"
                      size={20}
                      style={{ color: '#6EC84A', display: 'inline-block' }}
                    />
                  </td>
                </tr>
              ) : users.length === 0 ? (
                <tr>
                  <td
                    colSpan={6}
                    style={{
                      padding: 24,
                      textAlign: 'center',
                      color: DASHBOARD_THEME.textMuted,
                      fontSize: 13,
                    }}
                  >
                    No users matching criteria.
                  </td>
                </tr>
              ) : (
                users.map((row) => (
                  <tr
                    key={row.id}
                    style={{
                      borderBottom: '1px solid rgba(255,255,255,0.03)',
                      fontSize: 13,
                    }}
                  >
                    <td style={{ padding: 12, fontWeight: 600, color: '#FFF' }}>{row.fullName}</td>
                    <td style={{ padding: 12, color: DASHBOARD_THEME.textSecondary }}>
                      {row.email}
                    </td>
                    <td style={{ padding: 12 }}>
                      <span
                        style={{
                          background:
                            row.role === 'Admin'
                              ? 'rgba(255, 117, 11, 0.15)'
                              : 'rgba(110, 200, 74, 0.15)',
                          color: row.role === 'Admin' ? '#FF750B' : '#6EC84A',
                          padding: '3px 8px',
                          borderRadius: 6,
                          fontSize: 11,
                          fontWeight: 700,
                        }}
                      >
                        {row.role}
                      </span>
                    </td>
                    <td style={{ padding: 12 }}>
                      <div style={{ display: 'flex', alignItems: 'center', gap: 6 }}>
                        {row.isActive ? (
                          <>
                            <CheckCircle size={14} style={{ color: '#6EC84A' }} />
                            <span style={{ color: '#6EC84A' }}>Active</span>
                          </>
                        ) : (
                          <>
                            <XCircle size={14} style={{ color: '#EF5350' }} />
                            <span style={{ color: '#EF5350' }}>Blocked</span>
                          </>
                        )}
                      </div>
                    </td>
                    <td style={{ padding: 12, color: DASHBOARD_THEME.textMuted }}>
                      {formatDateTime(row.createdDate)}
                    </td>
                    <td style={{ padding: 12 }}>
                      <div
                        style={{
                          display: 'flex',
                          alignItems: 'center',
                          justifyContent: 'center',
                          gap: 12,
                        }}
                      >
                        <button
                          type="button"
                          onClick={() => handleToggleActive(row.id)}
                          disabled={togglingUserId !== null}
                          style={{
                            background: 'transparent',
                            border: 'none',
                            cursor: togglingUserId !== null ? 'not-allowed' : 'pointer',
                            color: row.isActive ? '#EF5350' : '#6EC84A',
                            display: 'flex',
                            alignItems: 'center',
                            gap: 4,
                            fontSize: 12,
                            fontWeight: 600,
                            padding: '4px 8px',
                            borderRadius: 6,
                          }}
                        >
                          {row.isActive ? <UserMinus size={14} /> : <UserCheck size={14} />}
                          {row.isActive ? 'Block' : 'Activate'}
                        </button>

                        <button
                          type="button"
                          onClick={() => handleInspectUser(row.id)}
                          disabled={loadingUserStats}
                          style={{
                            background: 'rgba(255,255,255,0.06)',
                            border: '1px solid rgba(255,255,255,0.1)',
                            borderRadius: 6,
                            padding: '4px 10px',
                            color: '#FFF',
                            cursor: loadingUserStats ? 'not-allowed' : 'pointer',
                            fontSize: 12,
                            fontWeight: 500,
                            display: 'flex',
                            alignItems: 'center',
                            gap: 4,
                            opacity: loadingUserStats ? 0.6 : 1,
                          }}
                        >
                          {loadingUserStats ? (
                            <Loader2 className="animate-spin" size={13} />
                          ) : (
                            <Info size={13} />
                          )}
                          Details
                        </button>
                      </div>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>

        {/* Pagination controls */}
        {!loadingUsers && totalUsers > pageSize && (
          <div style={{ display: 'flex', justifyContent: 'center', gap: 12, marginTop: 20 }}>
            <button
              type="button"
              disabled={page <= 1}
              onClick={() => setPage((p) => Math.max(1, p - 1))}
              style={{
                padding: '6px 14px',
                borderRadius: 8,
                border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
                background: 'transparent',
                color: '#E8F0E9',
                cursor: page <= 1 ? 'not-allowed' : 'pointer',
                opacity: page <= 1 ? 0.4 : 1,
                fontSize: 12,
              }}
            >
              Previous
            </button>
            <button
              type="button"
              disabled={page * pageSize >= totalUsers}
              onClick={() => setPage((p) => p + 1)}
              style={{
                padding: '6px 14px',
                borderRadius: 8,
                border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
                background: 'transparent',
                color: '#E8F0E9',
                cursor: page * pageSize >= totalUsers ? 'not-allowed' : 'pointer',
                opacity: page * pageSize >= totalUsers ? 0.4 : 1,
                fontSize: 12,
              }}
            >
              Next
            </button>
          </div>
        )}
      </div>

      {/* User Inspect Modal */}
      <AnimatePresence>
        {selectedUserStats && (
          <div
            style={{
              position: 'fixed',
              top: 0,
              left: 0,
              right: 0,
              bottom: 0,
              background: 'rgba(0, 0, 0, 0.7)',
              backdropFilter: 'blur(8px)',
              zIndex: 999,
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              padding: 20,
            }}
          >
            <motion.div
              initial={{ opacity: 0, scale: 0.9 }}
              animate={{ opacity: 1, scale: 1 }}
              exit={{ opacity: 0, scale: 0.95 }}
              style={{
                background: '#0D2013',
                border: '1px solid rgba(110, 200, 74, 0.2)',
                borderRadius: 24,
                width: '100%',
                maxWidth: 620,
                boxShadow: '0 24px 64px rgba(0,0,0,0.6)',
                overflow: 'hidden',
                position: 'relative',
              }}
            >
              {/* Modal header */}
              <div
                style={{
                  display: 'flex',
                  alignItems: 'center',
                  justifyContent: 'space-between',
                  padding: '20px 24px',
                  borderBottom: '1px solid rgba(255,255,255,0.06)',
                }}
              >
                <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
                  <div
                    style={{
                      width: 42,
                      height: 42,
                      borderRadius: 12,
                      background: 'rgba(110, 200, 74, 0.15)',
                      display: 'flex',
                      alignItems: 'center',
                      justifyContent: 'center',
                      color: '#6EC84A',
                    }}
                  >
                    <Users size={20} />
                  </div>
                  <div>
                    <h3 style={{ margin: 0, fontSize: 16, fontWeight: 700, color: '#FFF' }}>
                      {selectedUserStats.user.fullName}
                    </h3>
                    <span style={{ fontSize: 11, color: '#6EC84A', fontWeight: 600 }}>
                      Farmer Details & Usage
                    </span>
                  </div>
                </div>
                <button
                  type="button"
                  onClick={() => setSelectedUserStats(null)}
                  style={{
                    background: 'transparent',
                    border: 'none',
                    color: DASHBOARD_THEME.textMuted,
                    cursor: 'pointer',
                  }}
                >
                  <X size={20} />
                </button>
              </div>

              {/* Modal Body */}
              <div style={{ padding: 24, maxHeight: '70vh', overflowY: 'auto' }}>
                {/* Profile Info */}
                <div
                  style={{
                    display: 'grid',
                    gridTemplateColumns: '1fr 1fr',
                    gap: 16,
                    marginBottom: 24,
                    background: 'rgba(255, 255, 255, 0.02)',
                    padding: 16,
                    borderRadius: 14,
                    border: '1px solid rgba(255,255,255,0.04)',
                  }}
                >
                  <div>
                    <span style={{ fontSize: 11, color: DASHBOARD_THEME.textMuted }}>Email</span>
                    <p style={{ margin: '4px 0 0 0', fontSize: 13, color: '#FFF', fontWeight: 500 }}>
                      {selectedUserStats.user.email}
                    </p>
                  </div>
                  <div>
                    <span style={{ fontSize: 11, color: DASHBOARD_THEME.textMuted }}>Phone</span>
                    <p style={{ margin: '4px 0 0 0', fontSize: 13, color: '#FFF', fontWeight: 500 }}>
                      {selectedUserStats.user.phoneNumber || '—'}
                    </p>
                  </div>
                  <div>
                    <span style={{ fontSize: 11, color: DASHBOARD_THEME.textMuted }}>Registered</span>
                    <p style={{ margin: '4px 0 0 0', fontSize: 13, color: '#FFF', fontWeight: 500 }}>
                      {formatDateTime(selectedUserStats.user.createdDate)}
                    </p>
                  </div>
                  <div>
                    <span style={{ fontSize: 11, color: DASHBOARD_THEME.textMuted }}>Status</span>
                    <p
                      style={{
                        margin: '4px 0 0 0',
                        fontSize: 13,
                        color: selectedUserStats.user.isActive ? '#6EC84A' : '#EF5350',
                        fontWeight: 600,
                      }}
                    >
                      {selectedUserStats.user.isActive ? 'Active' : 'Blocked'}
                    </p>
                  </div>
                </div>

                {/* Statistics counts */}
                <div style={{ display: 'flex', flexDirection: 'column', gap: 18 }}>
                  <h4
                    style={{
                      margin: 0,
                      fontSize: 13,
                      fontWeight: 700,
                      color: DASHBOARD_THEME.textSecondary,
                      textTransform: 'uppercase',
                      letterSpacing: '0.04em',
                    }}
                  >
                    AI Tool Execution Counts
                  </h4>

                  {/* Summary Bar */}
                  <div
                    style={{
                      display: 'flex',
                      alignItems: 'center',
                      justifyContent: 'space-between',
                      background: 'rgba(110, 200, 74, 0.08)',
                      border: '1px solid rgba(110, 200, 74, 0.15)',
                      padding: 12,
                      borderRadius: 12,
                    }}
                  >
                    <span style={{ fontSize: 13, color: '#FFF', fontWeight: 500 }}>
                      Total Predictions Done:
                    </span>
                    <span style={{ fontSize: 18, color: '#6EC84A', fontWeight: 800 }}>
                      {selectedUserStats.predictions.total}
                    </span>
                  </div>

                  <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                    {/* Agriculture */}
                    <div
                      style={{
                        display: 'flex',
                        justifyContent: 'space-between',
                        alignItems: 'center',
                        fontSize: 13,
                        borderBottom: '1px solid rgba(255,255,255,0.05)',
                        paddingBottom: 8,
                      }}
                    >
                      <span style={{ color: '#FFF' }}>Agriculture:</span>
                      <span style={{ color: '#6EC84A', fontWeight: 600 }}>
                        {selectedUserStats.predictions.agriculture.total} runs
                      </span>
                    </div>

                    {/* Aquaculture */}
                    <div
                      style={{
                        display: 'flex',
                        justifyContent: 'space-between',
                        alignItems: 'center',
                        fontSize: 13,
                        borderBottom: '1px solid rgba(255,255,255,0.05)',
                        paddingBottom: 8,
                      }}
                    >
                      <span style={{ color: '#FFF' }}>Aquaculture:</span>
                      <span style={{ color: '#7AD2D2', fontWeight: 600 }}>
                        {selectedUserStats.predictions.aquaculture.total} runs
                      </span>
                    </div>

                    {/* Weather */}
                    <div
                      style={{
                        display: 'flex',
                        justifyContent: 'space-between',
                        alignItems: 'center',
                        fontSize: 13,
                        borderBottom: '1px solid rgba(255,255,255,0.05)',
                        paddingBottom: 8,
                      }}
                    >
                      <span style={{ color: '#FFF' }}>Weather:</span>
                      <span style={{ color: '#FF750B', fontWeight: 600 }}>
                        {selectedUserStats.predictions.weather.total} runs
                      </span>
                    </div>

                    {/* Energy */}
                    <div
                      style={{
                        display: 'flex',
                        justifyContent: 'space-between',
                        alignItems: 'center',
                        fontSize: 13,
                        borderBottom: '1px solid rgba(255,255,255,0.05)',
                        paddingBottom: 8,
                      }}
                    >
                      <span style={{ color: '#FFF' }}>Energy Consumption:</span>
                      <span style={{ color: '#BC9A7E', fontWeight: 600 }}>
                        {selectedUserStats.predictions.energy.total} runs
                      </span>
                    </div>

                    {/* LLM Chat conversations */}
                    <div
                      style={{
                        display: 'flex',
                        justifyContent: 'space-between',
                        alignItems: 'center',
                        fontSize: 13,
                        paddingBottom: 4,
                      }}
                    >
                      <span style={{ color: '#FFF' }}>LLM Chat Advisor:</span>
                      <span style={{ color: '#FFA726', fontWeight: 600 }}>
                        {selectedUserStats.conversations} chats
                      </span>
                    </div>
                  </div>
                </div>
              </div>

              {/* Modal footer */}
              <div
                style={{
                  display: 'flex',
                  justifyContent: 'flex-end',
                  padding: '16px 24px',
                  borderTop: '1px solid rgba(255,255,255,0.06)',
                  background: 'rgba(0,0,0,0.15)',
                }}
              >
                <button
                  type="button"
                  onClick={() => setSelectedUserStats(null)}
                  style={{
                    background: '#6EC84A',
                    border: 'none',
                    borderRadius: 10,
                    padding: '8px 20px',
                    color: '#FFF',
                    cursor: 'pointer',
                    fontSize: 13,
                    fontWeight: 600,
                  }}
                >
                  Close
                </button>
              </div>
            </motion.div>
          </div>
        )}
      </AnimatePresence>
    </div>
  );
}
