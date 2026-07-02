/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { Suspense, useState } from 'react';
import { useRouter, useSearchParams } from 'next/navigation';
import { Mail, Lock, Eye, EyeOff, ArrowRight } from 'lucide-react';
import { AuthPageLayout } from '@/app/(auth)/_components/AuthPageLayout';
import { AuthCard, AuthCardHeader } from '@/app/(auth)/_components/AuthCard';
import { DarkInputField } from '@/app/(auth)/_components/DarkInputField';
import {
  AuthSubmitButton,
  AuthFooterLink,
  AuthCheckbox,
} from '@/app/(auth)/_components/AuthSubmitButton';
import { validateEmail } from '@/lib/validation/auth-validation';
import { login } from '@/lib/api/Auth';

function safeRedirectTarget(next: string | null): string {
  if (!next || !next.startsWith('/') || next.startsWith('//')) return '/dashboard';
  return next;
}

function LoginPageInner() {
  const router = useRouter();
  const searchParams = useSearchParams();

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showPw, setShowPw] = useState(false);
  const [rememberMe, setRememberMe] = useState(false);
  const [loading, setLoading] = useState(false);

  const [touchedEmail, setTouchedEmail] = useState(false);
  const [touchedPassword, setTouchedPassword] = useState(false);
  const [errorMessage, setErrorMessage] = useState('');

  const emailError =
    touchedEmail && !validateEmail(email).valid ? validateEmail(email).error : undefined;
  const passwordError = touchedPassword && !password ? 'Password is required' : undefined;

  const isValid = validateEmail(email).valid && password.length > 0;

  const handleSignIn = async () => {
    setTouchedEmail(true);
    setTouchedPassword(true);
    if (!isValid) return;
    setLoading(true);
    setErrorMessage('');
    try {
      const response = await login({ email, password, rememberMe });
      sessionStorage.setItem('agromind_name', `${response.firstName} ${response.lastName}`);
      const dest = safeRedirectTarget(searchParams.get('next'));
      router.push(dest);
    } catch (error: unknown) {
      const msg = error instanceof Error ? error.message : 'Unable to sign in.';
      setErrorMessage(msg);

      if (msg.toLowerCase().includes('confirm your email')) {
        sessionStorage.setItem('agromind_email', email);
        setErrorMessage(
          'Please confirm your email before logging in. Redirecting to verification page...',
        );
        setTimeout(() => {
          router.push('/verify-email');
        }, 1800);
      }
    } finally {
      setLoading(false);
    }
  };

  return (
    <AuthPageLayout>
      <AuthCard>
        <AuthCardHeader
          title="Welcome Back"
          subtitle="Enter your credentials to access your account"
        />

        <div className="space-y-6">
          <DarkInputField
            id="login-email"
            label="Email Address"
            icon={Mail}
            placeholder="farmer@agromind.ai"
            type="email"
            value={email}
            onChange={setEmail}
            onBlur={() => setTouchedEmail(true)}
            error={emailError}
          />

          <DarkInputField
            id="login-password"
            label="Password"
            icon={Lock}
            placeholder="••••••••"
            type={showPw ? 'text' : 'password'}
            value={password}
            onChange={setPassword}
            onBlur={() => setTouchedPassword(true)}
            error={passwordError}
            rightEl={
              <button
                type="button"
                onClick={() => setShowPw((p) => !p)}
                aria-label={showPw ? 'Hide password' : 'Show password'}
                style={{ color: 'rgba(255,255,255,0.40)' }}
              >
                {showPw ? <EyeOff size={16} /> : <Eye size={16} />}
              </button>
            }
          />

          <div className="flex items-center justify-between">
            <AuthCheckbox id="remember-me" checked={rememberMe} onChange={setRememberMe}>
              Remember me
            </AuthCheckbox>
            <a
              href="/forgot-password"
              style={{
                fontFamily: 'Plus Jakarta Sans, sans-serif',
                fontSize: '12.5px',
                color: '#6EC84A',
                fontWeight: 500,
                whiteSpace: 'nowrap',
              }}
            >
              Forgot password?
            </a>
          </div>

          <AuthSubmitButton
            label="Sign In"
            icon={<ArrowRight size={16} />}
            onClick={handleSignIn}
            loading={loading}
            disabled={!isValid || loading}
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

      <AuthFooterLink prompt="Don't have an account?" label="Sign Up" href="/register" />
    </AuthPageLayout>
  );
}

export default function LoginPage() {
  return (
    <Suspense
      fallback={
        <AuthPageLayout>
          <AuthCard>
            <AuthCardHeader title="Welcome Back" subtitle="Loading…" />
          </AuthCard>
        </AuthPageLayout>
      }
    >
      <LoginPageInner />
    </Suspense>
  );
}
