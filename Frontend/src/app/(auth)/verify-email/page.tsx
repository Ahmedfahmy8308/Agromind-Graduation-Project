/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { Suspense, useState, useEffect } from 'react';
import { useRouter, useSearchParams } from 'next/navigation';
import { CheckCircle, RefreshCw } from 'lucide-react';
import { AuthPageLayout } from '@/app/(auth)/_components/AuthPageLayout';
import { AuthCard, AuthCardHeader } from '@/app/(auth)/_components/AuthCard';
import { OTPBoxes } from '@/app/(auth)/_components/OTPBoxes';
import { AuthSubmitButton } from '@/app/(auth)/_components/AuthSubmitButton';
import { validateOTP } from '@/lib/validation/auth-validation';
import { confirmEmail, resendConfirmation } from '@/lib/api/Auth';

const RESEND_COOLDOWN = 60;

function VerifyEmailContent() {
  const router = useRouter();
  const params = useSearchParams();
  const mode = params.get('mode');

  const [digits, setDigits] = useState<string[]>(Array(6).fill(''));
  const [touched, setTouched] = useState(false);
  const [loading, setLoading] = useState(false);
  const [cooldown, setCooldown] = useState(0);
  const [email] = useState(() => {
    if (typeof window === 'undefined') return 'your email';
    return (
      (mode === 'reset'
        ? sessionStorage.getItem('agromind_reset_email')
        : sessionStorage.getItem('agromind_email')) ?? 'your email'
    );
  });

  useEffect(() => {
    if (cooldown <= 0) return;
    const id = setInterval(() => setCooldown((c) => c - 1), 1000);
    return () => clearInterval(id);
  }, [cooldown]);

  const [errorMessage, setErrorMessage] = useState('');

  const handleVerify = async () => {
    setTouched(true);
    if (!validateOTP(digits).valid) return;
    setLoading(true);
    setErrorMessage('');
    try {
      const emailParam =
        mode === 'reset'
          ? sessionStorage.getItem('agromind_reset_email')
          : sessionStorage.getItem('agromind_email');
      const userId = params.get('userId') ?? emailParam ?? '';
      const token = params.get('token') ?? digits.join('');
      if (!userId || !token) {
        setErrorMessage('Missing email or confirmation token.');
        return;
      }
      if (mode !== 'reset') {
        await confirmEmail(userId, token);
      }
      router.push(mode === 'reset' ? `/reset-password?token=${token}` : '/onboarding');
    } catch (error: unknown) {
      setErrorMessage(error instanceof Error ? error.message : 'Unable to verify email.');
    } finally {
      setLoading(false);
    }
  };

  const handleResend = async () => {
    if (cooldown > 0) return;
    if (!email || email === 'your email') {
      setErrorMessage('Email address not available for resending.');
      return;
    }
    setDigits(Array(6).fill(''));
    setTouched(false);
    setErrorMessage('');
    setCooldown(RESEND_COOLDOWN);
    try {
      await resendConfirmation(email);
    } catch (error: unknown) {
      setErrorMessage(error instanceof Error ? error.message : 'Unable to resend confirmation.');
    }
  };

  return (
    <AuthPageLayout>
      <AuthCard>
        <AuthCardHeader
          title="Verify Your Email"
          subtitle={`Enter the 6-digit code sent to ${email}`}
        />
        <div className="space-y-6">
          <OTPBoxes
            digits={digits}
            onChange={setDigits}
            error={touched ? validateOTP(digits).error : undefined}
          />
          <AuthSubmitButton
            label="Verify Code"
            icon={<CheckCircle size={16} />}
            onClick={handleVerify}
            loading={loading}
            disabled={!digits.every(Boolean) || loading}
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
      <div
        className="mt-5 text-center"
        style={{ fontFamily: 'DM Sans,sans-serif', fontSize: 14, color: 'rgba(255,255,255,0.38)' }}
      >
        <span>Didn&apos;t receive the code?</span>
        <br />
        <button
          onClick={handleResend}
          disabled={cooldown > 0}
          className="flex items-center gap-1.5 mx-auto mt-1.5"
          style={{
            color: cooldown > 0 ? 'rgba(255,255,255,0.25)' : '#6EC84A',
            fontWeight: 500,
            cursor: cooldown > 0 ? 'not-allowed' : 'pointer',
          }}
        >
          <span>Resend{cooldown > 0 ? ` (${cooldown}s)` : ''}</span>
          <RefreshCw
            size={13}
            style={{ animation: cooldown > 0 ? 'spin 1s linear infinite' : 'none' }}
          />
        </button>
      </div>
    </AuthPageLayout>
  );
}

export default function VerifyEmailPage() {
  return (
    <Suspense>
      <VerifyEmailContent />
    </Suspense>
  );
}
