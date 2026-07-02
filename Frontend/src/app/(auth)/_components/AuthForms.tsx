/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';
import { Mail, Lock, Eye, EyeOff, User } from 'lucide-react';
import {
  InputField,
  SocialDivider,
  SocialButtons,
  SubmitButton,
} from '@/app/(auth)/_components/AuthFormElements';
import { ROLES } from '@/lib/data/constants';
import { login, register } from '@/lib/api/Auth';
import { validateEmail, validatePassword } from '@/lib/validation/auth-validation';

export function LoginForm({ onSwitch }: { onSwitch: () => void }) {
  const router = useRouter();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showPw, setShowPw] = useState(false);
  const [loading, setLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState('');

  const handleSignIn = async () => {
    if (loading) return;
    const emailCheck = validateEmail(email);
    if (!emailCheck.valid) {
      setErrorMessage(emailCheck.error ?? 'Enter a valid email address.');
      return;
    }
    if (!password) {
      setErrorMessage('Password is required.');
      return;
    }
    setLoading(true);
    setErrorMessage('');
    try {
      const response = await login({ email, password });
      sessionStorage.setItem('agromind_name', `${response.firstName} ${response.lastName}`);
      router.push('/onboarding');
    } catch (error: unknown) {
      setErrorMessage(error instanceof Error ? error.message : 'Unable to sign in.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="space-y-4">
      <InputField
        id="login-email"
        icon={Mail}
        placeholder="your@email.com"
        type="email"
        value={email}
        onChange={setEmail}
      />
      <div className="space-y-1">
        <InputField
          id="login-password"
          icon={Lock}
          placeholder="••••••••"
          type={showPw ? 'text' : 'password'}
          value={password}
          onChange={setPassword}
          rightEl={
            <button type="button" onClick={() => setShowPw(!showPw)} style={{ color: '#7A8C78' }}>
              {showPw ? <EyeOff size={16} /> : <Eye size={16} />}
            </button>
          }
        />
        <div className="flex justify-end">
          <button
            type="button"
            style={{
              fontFamily: 'Plus Jakarta Sans, sans-serif',
              fontSize: '13px',
              color: '#3A8C2F',
            }}
          >
            Forgot password?
          </button>
        </div>
      </div>
      <SubmitButton onClick={handleSignIn} label={loading ? 'Signing in...' : 'Sign In'} />
      {errorMessage ? (
        <p
          style={{
            fontFamily: 'Plus Jakarta Sans, sans-serif',
            fontSize: '13px',
            color: '#B42318',
          }}
        >
          {errorMessage}
        </p>
      ) : null}
      <SocialDivider />
      <SocialButtons onSocial={handleSignIn} />
      <p
        className="text-center pt-1"
        style={{ fontFamily: 'Plus Jakarta Sans, sans-serif', fontSize: '13px', color: '#7A8C78' }}
      >
        Don&apos;t have an account?{' '}
        <button type="button" onClick={onSwitch} style={{ color: '#3A8C2F', fontWeight: 500 }}>
          Sign up →
        </button>
      </p>
    </div>
  );
}

export function RegisterForm({ onSwitch }: { onSwitch: () => void }) {
  const router = useRouter();
  const [firstName, setFirstName] = useState('');
  const [lastName, setLastName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showPw, setShowPw] = useState(false);
  const [role, setRole] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState('');

  const handleCreate = async () => {
    if (loading) return;
    const trimmedFirst = firstName.trim();
    const trimmedLast = lastName.trim();
    if (!trimmedFirst || !trimmedLast) {
      setErrorMessage('First and last name are required.');
      return;
    }
    const emailCheck = validateEmail(email);
    if (!emailCheck.valid) {
      setErrorMessage(emailCheck.error ?? 'Enter a valid email address.');
      return;
    }
    const passwordCheck = validatePassword(password);
    if (!passwordCheck.valid) {
      setErrorMessage(passwordCheck.error ?? 'Enter a stronger password.');
      return;
    }
    setLoading(true);
    setErrorMessage('');
    try {
      await register({
        firstName: trimmedFirst,
        lastName: trimmedLast,
        email,
        password,
      });
      sessionStorage.setItem('agromind_name', `${trimmedFirst} ${trimmedLast}`);
      sessionStorage.setItem('agromind_email', email);
      router.push('/verify-email');
    } catch (error: unknown) {
      setErrorMessage(error instanceof Error ? error.message : 'Unable to create account.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="space-y-4">
      <div className="grid grid-cols-2 gap-3">
        <InputField
          id="register-firstname"
          icon={User}
          placeholder="First name"
          value={firstName}
          onChange={setFirstName}
        />
        <InputField
          id="register-lastname"
          icon={User}
          placeholder="Last name"
          value={lastName}
          onChange={setLastName}
        />
      </div>
      <InputField
        id="register-email"
        icon={Mail}
        placeholder="your@email.com"
        type="email"
        value={email}
        onChange={setEmail}
      />
      <InputField
        id="register-password"
        icon={Lock}
        placeholder="Create password"
        type={showPw ? 'text' : 'password'}
        value={password}
        onChange={setPassword}
        rightEl={
          <button type="button" onClick={() => setShowPw(!showPw)} style={{ color: '#7A8C78' }}>
            {showPw ? <EyeOff size={16} /> : <Eye size={16} />}
          </button>
        }
      />
      <div>
        <p
          className="mb-2"
          style={{
            fontFamily: 'Plus Jakarta Sans, sans-serif',
            fontWeight: 500,
            fontSize: '13px',
            color: '#1C2B1A',
          }}
        >
          I am a…
        </p>
        <div className="grid grid-cols-2 gap-2.5">
          {ROLES.map((r) => {
            const selected = role === r.id;
            const Icon = r.icon;
            return (
              <button
                key={r.id}
                id={`role-${r.id}`}
                type="button"
                onClick={() => setRole(r.id)}
                className="flex items-center gap-2.5 p-3 rounded-xl text-left transition-all duration-200"
                style={{
                  background: selected ? 'rgba(58,140,47,0.08)' : 'rgba(255,255,255,0.6)',
                  border: selected ? '1.5px solid #3A8C2F' : '1.5px solid rgba(143,102,74,0.15)',
                  boxShadow: selected ? '0 2px 8px rgba(58,140,47,0.15)' : 'none',
                }}
              >
                <Icon size={18} style={{ color: selected ? r.color : '#7A8C78', flexShrink: 0 }} />
                <span
                  style={{
                    fontFamily: 'Plus Jakarta Sans, sans-serif',
                    fontWeight: selected ? 600 : 400,
                    fontSize: '13px',
                    color: selected ? '#3A8C2F' : '#7A8C78',
                  }}
                >
                  {r.label}
                </span>
              </button>
            );
          })}
        </div>
      </div>
      <SubmitButton
        onClick={handleCreate}
        label={loading ? 'Creating account...' : 'Create Account'}
      />
      {errorMessage ? (
        <p
          style={{
            fontFamily: 'Plus Jakarta Sans, sans-serif',
            fontSize: '13px',
            color: '#B42318',
          }}
        >
          {errorMessage}
        </p>
      ) : null}
      <SocialDivider />
      <SocialButtons onSocial={handleCreate} />
      <p
        className="text-center pt-1"
        style={{ fontFamily: 'Plus Jakarta Sans, sans-serif', fontSize: '13px', color: '#7A8C78' }}
      >
        Already have an account?{' '}
        <button type="button" onClick={onSwitch} style={{ color: '#3A8C2F', fontWeight: 500 }}>
          Sign in →
        </button>
      </p>
    </div>
  );
}
