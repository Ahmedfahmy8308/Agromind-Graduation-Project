/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';
import { Lock, Eye, EyeOff, ShieldCheck } from 'lucide-react';
import { AuthPageLayout } from '@/app/(auth)/_components/AuthPageLayout';
import { AuthCard, AuthCardHeader } from '@/app/(auth)/_components/AuthCard';
import { DarkInputField } from '@/app/(auth)/_components/DarkInputField';
import { AuthSubmitButton, AuthFooterLink } from '@/app/(auth)/_components/AuthSubmitButton';
import { validatePassword } from '@/lib/validation/auth-validation';
import { resetPassword } from '@/lib/api/Auth';

function EyeToggle({ show, onToggle }: { show: boolean; onToggle: () => void }) {
  return (
    <button
      type="button"
      onClick={onToggle}
      aria-label={show ? 'Hide password' : 'Show password'}
      style={{ color: 'rgba(255,255,255,0.40)' }}
    >
      {show ? <EyeOff size={16} /> : <Eye size={16} />}
    </button>
  );
}

export default function ResetPasswordPage() {
  const router = useRouter();
  const [password, setPassword] = useState('');
  const [confirm, setConfirm] = useState('');
  const [showPw, setShowPw] = useState(false);
  const [showCfm, setShowCfm] = useState(false);
  const [loading, setLoading] = useState(false);
  const [done, setDone] = useState(false);
  const [tPw, setTPw] = useState(false);
  const [tCfm, setTCfm] = useState(false);

  const pwVal = validatePassword(password);
  const isValid = pwVal.valid && password === confirm;

  const [errorMessage, setErrorMessage] = useState('');
  const email =
    typeof window !== 'undefined' ? sessionStorage.getItem('agromind_reset_email') ?? '' : '';
  const token =
    typeof window !== 'undefined'
      ? new URLSearchParams(window.location.search).get('token') ?? ''
      : '';

  const handleReset = async () => {
    setTPw(true);
    setTCfm(true);
    if (!isValid) return;
    if (!email) {
      setErrorMessage('Reset email not found. Please start password recovery again.');
      return;
    }
    if (!token) {
      setErrorMessage('Verification token is missing from the reset link.');
      return;
    }
    setLoading(true);
    setErrorMessage('');
    try {
      await resetPassword({ email, token, newPassword: password, confirmPassword: confirm });
      setDone(true);
      setTimeout(() => router.push('/login'), 1200);
    } catch (error: unknown) {
      setErrorMessage(error instanceof Error ? error.message : 'Unable to reset password.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <AuthPageLayout>
      <AuthCard>
        <AuthCardHeader
          title="Reset your password"
          subtitle="Choose a strong new password for your account."
        />
        <div className="space-y-6">
          <DarkInputField
            id="reset-password"
            label="New Password"
            icon={Lock}
            placeholder="••••••••"
            type={showPw ? 'text' : 'password'}
            value={password}
            onChange={setPassword}
            onBlur={() => setTPw(true)}
            error={tPw ? pwVal.error : undefined}
            rightEl={<EyeToggle show={showPw} onToggle={() => setShowPw((p) => !p)} />}
          />
          <DarkInputField
            id="reset-confirm"
            label="Confirm Password"
            icon={Lock}
            placeholder="••••••••"
            type={showCfm ? 'text' : 'password'}
            value={confirm}
            onChange={setConfirm}
            onBlur={() => setTCfm(true)}
            error={tCfm && confirm !== password ? 'Passwords do not match' : undefined}
            rightEl={<EyeToggle show={showCfm} onToggle={() => setShowCfm((p) => !p)} />}
          />
          {done && (
            <p
              style={{
                fontFamily: 'Plus Jakarta Sans,sans-serif',
                fontSize: 13,
                color: '#6EC84A',
                background: 'rgba(110,200,74,0.08)',
                border: '1px solid rgba(110,200,74,0.25)',
                borderRadius: 10,
                padding: '10px 14px',
              }}
            >
              Password updated! Redirecting to login…
            </p>
          )}
          <AuthSubmitButton
            label="Update Password"
            icon={<ShieldCheck size={16} />}
            onClick={handleReset}
            loading={loading}
            disabled={done || loading}
          />
          {errorMessage ? (
            <p
              style={{
                fontFamily: 'Plus Jakarta Sans,sans-serif',
                fontSize: 13,
                color: '#F87171',
                marginTop: 10,
              }}
            >
              {errorMessage}
            </p>
          ) : null}
        </div>
      </AuthCard>
      <AuthFooterLink prompt="Remembered your password?" label="Login" href="/login" />
    </AuthPageLayout>
  );
}
