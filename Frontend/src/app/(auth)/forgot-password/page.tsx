/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';
import { Mail, Send } from 'lucide-react';
import { AuthPageLayout } from '@/app/(auth)/_components/AuthPageLayout';
import { AuthCard, AuthCardHeader } from '@/app/(auth)/_components/AuthCard';
import { DarkInputField } from '@/app/(auth)/_components/DarkInputField';
import { AuthSubmitButton, AuthFooterLink } from '@/app/(auth)/_components/AuthSubmitButton';
import { validateEmail } from '@/lib/validation/auth-validation';
import { forgotPassword } from '@/lib/api/Auth';

export default function ForgotPasswordPage() {
  const router = useRouter();

  const [email, setEmail] = useState('');
  const [touched, setTouched] = useState(false);
  const [loading, setLoading] = useState(false);
  const [sent, setSent] = useState(false);

  const validation = validateEmail(email);
  const emailError = touched && !validation.valid ? validation.error : undefined;

  const [errorMessage, setErrorMessage] = useState('');

  const handleSend = async () => {
    setTouched(true);
    if (!validation.valid) return;
    setLoading(true);
    setErrorMessage('');
    try {
      await forgotPassword({ email });
      setSent(true);
      sessionStorage.setItem('agromind_reset_email', email);
      setTimeout(() => router.push('/verify-email?mode=reset'), 1200);
    } catch (error: unknown) {
      setErrorMessage(error instanceof Error ? error.message : 'Unable to send reset email.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <AuthPageLayout>
      <AuthCard>
        <AuthCardHeader
          title="Forgot your password?"
          subtitle="Enter your email to receive a verification code."
        />

        <div className="space-y-6">
          <DarkInputField
            id="forgot-email"
            label="Email Address"
            icon={Mail}
            placeholder="farmer@agromind.ai"
            type="email"
            value={email}
            onChange={setEmail}
            onBlur={() => setTouched(true)}
            error={emailError}
          />

          {sent && (
            <p
              style={{
                fontFamily: 'Plus Jakarta Sans, sans-serif',
                fontSize: '13px',
                color: '#6EC84A',
                background: 'rgba(110,200,74,0.08)',
                border: '1px solid rgba(110,200,74,0.25)',
                borderRadius: '10px',
                padding: '10px 14px',
              }}
            >
              Verification code sent! Redirecting…
            </p>
          )}

          <AuthSubmitButton
            label="Send Verification Code"
            icon={<Send size={15} />}
            onClick={handleSend}
            loading={loading}
            disabled={!validation.valid || sent || loading}
          />
          {errorMessage ? (
            <p
              style={{
                fontFamily: 'Plus Jakarta Sans, sans-serif',
                fontSize: '13px',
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
