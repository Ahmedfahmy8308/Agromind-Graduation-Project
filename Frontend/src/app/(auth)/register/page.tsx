/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';
import { User, Mail, Lock, Eye, EyeOff, ArrowRight } from 'lucide-react';
import { AuthPageLayout } from '@/app/(auth)/_components/AuthPageLayout';
import { AuthCard, AuthCardHeader } from '@/app/(auth)/_components/AuthCard';
import { DarkInputField } from '@/app/(auth)/_components/DarkInputField';
import {
  AuthSubmitButton,
  AuthFooterLink,
  AuthCheckbox,
} from '@/app/(auth)/_components/AuthSubmitButton';
import {
  validateEmail,
  validatePassword,
  validateFullName,
} from '@/lib/validation/auth-validation';
import { register } from '@/lib/api/Auth';

export default function RegisterPage() {
  const router = useRouter();

  const [fullName, setFullName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showPw, setShowPw] = useState(false);
  const [agreed, setAgreed] = useState(false);
  const [loading, setLoading] = useState(false);

  const [touchedName, setTouchedName] = useState(false);
  const [touchedEmail, setTouchedEmail] = useState(false);
  const [touchedPassword, setTouchedPassword] = useState(false);
  const [touchedTerms, setTouchedTerms] = useState(false);

  const nameError = touchedName ? validateFullName(fullName).error : undefined;
  const emailError = touchedEmail ? validateEmail(email).error : undefined;
  const passwordError = touchedPassword ? validatePassword(password).error : undefined;
  const termsError = touchedTerms && !agreed ? 'You must agree to continue' : undefined;

  const isValid =
    validateFullName(fullName).valid &&
    validateEmail(email).valid &&
    validatePassword(password).valid &&
    agreed;

  const [errorMessage, setErrorMessage] = useState('');

  const handleCreate = async () => {
    setTouchedName(true);
    setTouchedEmail(true);
    setTouchedPassword(true);
    setTouchedTerms(true);
    if (!isValid) return;
    setLoading(true);
    setErrorMessage('');
    try {
      const [firstName, ...rest] = fullName.trim().split(' ');
      const lastName = rest.length > 0 ? rest.join(' ') : 'User';
      await register({
        firstName,
        lastName,
        email,
        password,
        phoneNumber: '',
      });
      sessionStorage.setItem('agromind_email', email);
      router.push('/verify-email');
    } catch (error: unknown) {
      setErrorMessage(error instanceof Error ? error.message : 'Unable to create account.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <AuthPageLayout>
      <AuthCard>
        <AuthCardHeader
          title="Create Your Account"
          subtitle="Join the future of AI-driven agriculture"
        />

        <div className="space-y-6">
          {/* Full Name */}
          <DarkInputField
            id="register-name"
            label="Full Name"
            icon={User}
            placeholder="Enter your full name"
            value={fullName}
            onChange={setFullName}
            onBlur={() => setTouchedName(true)}
            error={nameError}
          />

          {/* Email */}
          <DarkInputField
            id="register-email"
            label="Email Address"
            icon={Mail}
            placeholder="farmer@agromind.ai"
            type="email"
            value={email}
            onChange={setEmail}
            onBlur={() => setTouchedEmail(true)}
            error={emailError}
          />

          {/* Password */}
          <DarkInputField
            id="register-password"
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

          {/* Terms */}
          <div>
            <AuthCheckbox
              id="agree-terms"
              checked={agreed}
              onChange={(v) => {
                setAgreed(v);
                setTouchedTerms(true);
              }}
            >
              I agree to the{' '}
              <a href="#" style={{ color: '#6EC84A' }}>
                Terms of Service
              </a>{' '}
              and{' '}
              <a href="#" style={{ color: '#6EC84A' }}>
                Privacy Policy
              </a>
              .
            </AuthCheckbox>
            {termsError && (
              <p
                style={{
                  fontFamily: 'Plus Jakarta Sans, sans-serif',
                  fontSize: '12px',
                  color: '#F87171',
                  marginTop: '4px',
                }}
              >
                {termsError}
              </p>
            )}
          </div>

          <AuthSubmitButton
            label="Create Account"
            icon={<ArrowRight size={16} />}
            onClick={handleCreate}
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

      <AuthFooterLink prompt="Already have an account?" label="Login" href="/login" />
    </AuthPageLayout>
  );
}
