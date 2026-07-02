/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useEffect, useMemo, useState } from 'react';
import { motion } from 'framer-motion';
import { User, Mail, Phone, Building2, Check, Camera, Save, Loader2 } from 'lucide-react';
import { DASHBOARD_THEME } from '@/lib/themes/dashboard-themes';
import { ProfileSection } from './components/ProfileSection';
import { ProfileField } from './components/ProfileField';
import { ProfileStat } from './components/ProfileStat';
import { getFarmerProfile, getFarmerStats, updateFarmerProfile } from '@/lib/api/Farmers';

export default function DashboardProfile() {
  const [firstName, setFirstName] = useState('');
  const [lastName, setLastName] = useState('');
  const [email, setEmail] = useState('');
  const [phone, setPhone] = useState('');
  const [organization, setOrganization] = useState('');
  const [bio, setBio] = useState('');
  const [createdDate, setCreatedDate] = useState<string | null>(null);
  const [verified, setVerified] = useState(false);
  const [totalPredictions, setTotalPredictions] = useState<number | null>(null);
  const [conversations, setConversations] = useState<number | null>(null);
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [savedHint, setSavedHint] = useState(false);

  useEffect(() => {
    let cancelled = false;
    (async () => {
      setLoading(true);
      setError(null);
      try {
        const [profile, stats] = await Promise.all([getFarmerProfile(), getFarmerStats()]);
        if (cancelled) return;
        setFirstName(profile.firstName ?? '');
        setLastName(profile.lastName ?? '');
        setEmail(profile.email ?? '');
        setPhone(profile.phoneNumber ?? '');
        setOrganization(profile.organization ?? '');
        setBio(profile.bio ?? '');
        setCreatedDate(profile.createdDate);
        setVerified(profile.isVerified);
        setTotalPredictions(stats.totalPredictions);
        setConversations(stats.conversations);
      } catch (e: unknown) {
        if (!cancelled) setError(e instanceof Error ? e.message : 'Could not load profile.');
      } finally {
        if (!cancelled) setLoading(false);
      }
    })();
    return () => {
      cancelled = true;
    };
  }, []);

  const initials = useMemo(() => {
    const a = (firstName.trim()[0] ?? '?').toUpperCase();
    const b = (lastName.trim()[0] ?? '').toUpperCase();
    return `${a}${b}`.slice(0, 2);
  }, [firstName, lastName]);

  const memberSince = useMemo(() => {
    if (!createdDate) return '—';
    try {
      const d = new Date(createdDate);
      return d.toLocaleDateString(undefined, { month: 'short', year: 'numeric' });
    } catch {
      return '—';
    }
  }, [createdDate]);

  const handleSave = async () => {
    setSaving(true);
    setError(null);
    setSavedHint(false);
    try {
      await updateFarmerProfile({
        firstName: firstName.trim() || undefined,
        lastName: lastName.trim() || undefined,
        phoneNumber: phone.trim() || undefined,
        organization: organization.trim() || undefined,
        bio: bio.trim() || undefined,
      });
      setSavedHint(true);
      setTimeout(() => setSavedHint(false), 2400);
    } catch (e: unknown) {
      setError(e instanceof Error ? e.message : 'Unable to save.');
    } finally {
      setSaving(false);
    }
  };

  if (loading) {
    return (
      <div
        className="flex flex-col items-center justify-center gap-3 py-24"
        style={{ color: DASHBOARD_THEME.textMuted }}
      >
        <Loader2 className="animate-spin" size={28} />
        <span style={{ fontFamily: "'Inter', sans-serif", fontSize: 14 }}>Loading profile…</span>
      </div>
    );
  }

  if (error && !firstName && !email) {
    return (
      <p style={{ fontFamily: "'Inter', sans-serif", fontSize: 14, color: '#F87171' }}>{error}</p>
    );
  }

  return (
    <div className="flex flex-col gap-6">
      <motion.div
        className="profile-page-heading"
        initial={{ opacity: 0, y: -12 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.4 }}
      >
        <h1
          style={{
            fontFamily: "'Plus Jakarta Sans', sans-serif",
            fontWeight: 800,
            fontSize: 'clamp(22px,3vw,30px)',
            color: DASHBOARD_THEME.textPrimary,
            margin: 0,
          }}
        >
          Profile &amp; Settings
        </h1>
        <p
          style={{
            fontFamily: "'Inter', sans-serif",
            fontSize: 14,
            color: DASHBOARD_THEME.textSecondary,
            marginTop: 6,
          }}
        >
          Data from your AgroMind account (backend API).
        </p>
      </motion.div>

      <motion.div
        initial={{ opacity: 0, y: 16 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.44, ease: [0.22, 1, 0.36, 1] }}
        className="profile-hero-card"
        style={{
          background: DASHBOARD_THEME.cardBg,
          border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
          borderRadius: 24,
          padding: '28px 32px',
          boxShadow: DASHBOARD_THEME.cardShadow,
          backdropFilter: 'blur(14px)',
          display: 'flex',
          alignItems: 'center',
          gap: 24,
          flexWrap: 'wrap',
        }}
      >
        <div style={{ position: 'relative', flexShrink: 0 }}>
          <div
            style={{
              width: 88,
              height: 88,
              borderRadius: '50%',
              background: DASHBOARD_THEME.agriculture.grad,
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              boxShadow: `0 0 0 3px rgba(110,200,74,0.30), 0 8px 28px ${DASHBOARD_THEME.agriculture.shadow}`,
            }}
          >
            <span
              style={{
                fontFamily: "'Plus Jakarta Sans', sans-serif",
                fontWeight: 800,
                fontSize: 28,
                color: '#FFFFFF',
              }}
            >
              {initials}
            </span>
          </div>
          <button
            type="button"
            aria-label="Avatar (display only)"
            style={{
              position: 'absolute',
              bottom: 2,
              right: 2,
              width: 28,
              height: 28,
              borderRadius: '50%',
              background: '#0C1A10',
              border: '2px solid rgba(110,200,74,0.35)',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              cursor: 'default',
              boxShadow: '0 2px 8px rgba(0,0,0,0.30)',
            }}
          >
            <Camera size={12} color="#6EC84A" />
          </button>
        </div>
        <div style={{ flex: '1 1 180px', minWidth: 0 }}>
          <div
            style={{
              fontFamily: "'Plus Jakarta Sans', sans-serif",
              fontWeight: 800,
              fontSize: 22,
              color: DASHBOARD_THEME.textPrimary,
            }}
          >
            {`${firstName} ${lastName}`.trim() || 'Farmer'}
          </div>
          <div
            className="inline-flex items-center gap-1.5 mt-2 rounded-full px-3 py-1"
            style={{
              background: verified ? 'rgba(110,200,74,0.10)' : 'rgba(245,158,11,0.12)',
              border: verified
                ? '1px solid rgba(110,200,74,0.22)'
                : '1px solid rgba(245,158,11,0.22)',
            }}
          >
            <Check size={10} color={verified ? '#6EC84A' : '#f59e0b'} strokeWidth={3} />
            <span
              style={{
                fontFamily: "'Inter', sans-serif",
                fontWeight: 600,
                fontSize: 11,
                color: verified ? '#6EC84A' : '#f59e0b',
              }}
            >
              {verified ? 'Verified account' : 'Verification pending'}
            </span>
          </div>
        </div>
        <div className="flex gap-2.5 flex-wrap profile-stats-strip" style={{ flexShrink: 0 }}>
          <ProfileStat
            value={totalPredictions !== null ? totalPredictions.toLocaleString() : '—'}
            label="Predictions"
          />
          <ProfileStat value={conversations !== null ? String(conversations) : '—'} label="Chats" />
          <ProfileStat value={memberSince} label="Member since" />
        </div>
      </motion.div>

      <div className="profile-main-cols flex gap-5 flex-wrap items-stretch">
        <div style={{ flex: '3 1 340px' }}>
          <ProfileSection
            icon={User}
            title="Personal Information"
            subtitle="Synced with the server on save"
            accent={DASHBOARD_THEME.agriculture.accent}
            delay={0.08}
          >
            {error ? (
              <p style={{ fontFamily: "'Inter', sans-serif", fontSize: 13, color: '#F87171' }}>
                {error}
              </p>
            ) : null}
            <div className="grid grid-cols-2 gap-3.5 profile-fields-grid">
              <ProfileField
                label="First name"
                value={firstName}
                icon={User}
                onChange={setFirstName}
              />
              <ProfileField label="Last name" value={lastName} icon={User} onChange={setLastName} />
              <ProfileField label="Email" value={email} icon={Mail} readOnly type="email" />
              <ProfileField label="Phone" value={phone} icon={Phone} onChange={setPhone} />
              <ProfileField
                label="Organization"
                value={organization}
                icon={Building2}
                onChange={setOrganization}
              />
              <ProfileField label="Bio" value={bio} icon={User} onChange={setBio} />
            </div>
            <p
              style={{
                fontFamily: "'Inter', sans-serif",
                fontSize: 11,
                color: DASHBOARD_THEME.textMuted,
                marginTop: 8,
              }}
            >
              Email changes are not supported here — contact support if you need to update it.
            </p>
            <div className="flex justify-end mt-4 items-center gap-3">
              {savedHint ? (
                <span style={{ fontFamily: "'Inter', sans-serif", fontSize: 13, color: '#6EC84A' }}>
                  Saved.
                </span>
              ) : null}
              <button
                type="button"
                onClick={handleSave}
                disabled={saving}
                style={{
                  display: 'flex',
                  alignItems: 'center',
                  gap: 8,
                  fontFamily: "'Inter', sans-serif",
                  fontWeight: 600,
                  fontSize: 13,
                  padding: '10px 22px',
                  borderRadius: 12,
                  border: 'none',
                  background: DASHBOARD_THEME.agriculture.grad,
                  color: '#FFFFFF',
                  cursor: saving ? 'wait' : 'pointer',
                  opacity: saving ? 0.75 : 1,
                  boxShadow: `0 4px 14px ${DASHBOARD_THEME.agriculture.shadow}`,
                }}
              >
                {saving ? <Loader2 size={14} className="animate-spin" /> : <Save size={14} />}
                Save changes
              </button>
            </div>
          </ProfileSection>
        </div>

        <div style={{ flex: '2 1 280px' }}>
          <motion.div
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.42, delay: 0.22 }}
            style={{
              background: DASHBOARD_THEME.cardBg,
              border: `1px solid ${DASHBOARD_THEME.cardBorder}`,
              borderRadius: 20,
              padding: '22px 24px',
              height: '100%',
              boxShadow: DASHBOARD_THEME.cardShadow,
            }}
          >
            <div
              style={{
                fontFamily: "'Plus Jakarta Sans', sans-serif",
                fontWeight: 800,
                fontSize: 16,
                color: DASHBOARD_THEME.textPrimary,
                marginBottom: 8,
              }}
            >
              Account
            </div>
            <p
              style={{
                fontFamily: "'Inter', sans-serif",
                fontSize: 12,
                color: DASHBOARD_THEME.textSecondary,
                lineHeight: 1.55,
                marginBottom: 16,
              }}
            >
              Your profile and usage statistics come directly from the Core API. Run prediction
              tools and LLM chats to see numbers increase on the dashboard.
            </p>
            <div
              style={{
                fontFamily: "'Inter', sans-serif",
                fontSize: 12,
                color: DASHBOARD_THEME.textMuted,
              }}
            >
              Signed in as{' '}
              <span style={{ color: DASHBOARD_THEME.textPrimary, fontWeight: 600 }}>{email}</span>
            </div>
          </motion.div>
        </div>
      </div>

      <style>{`
        @media (max-width: 767px) { .profile-page-heading { display: none !important; } }
        @media (max-width: 640px) { .profile-hero-card { padding: 18px 20px !important; gap: 14px !important; }
          .profile-stats-strip > * { flex: 1 1 calc(50% - 5px) !important; padding: 10px 8px !important; min-width: 0 !important; } }
        @media (max-width: 520px) { .profile-fields-grid { grid-template-columns: 1fr !important; } }
        @media (max-width: 767px) { .profile-main-cols > * { flex: 1 1 100% !important; } }
      `}</style>
    </div>
  );
}
