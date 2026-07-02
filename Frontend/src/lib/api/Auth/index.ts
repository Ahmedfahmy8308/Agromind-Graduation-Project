/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Auth API Client ────────────────────────────────────────────────────────────

import apiClient from '../client';
import type {
  RegisterRequest,
  LoginRequest,
  ForgotPasswordRequest,
  ResetPasswordRequest,
  ChangePasswordRequest,
  AuthResponse,
  CurrentUserResponse,
  RefreshTokenResponse,
  UserSessionsResponse,
  RevokeSessionRequest,
  SessionRevocationResponse,
} from '@/lib/types/Auth';

// ── Registration & Email Verification ─────────────────────────────────────────

/**
 * Register a new farmer/fisher account.
 * Backend sends a confirmation email after successful registration.
 */
export async function register(request: RegisterRequest): Promise<void> {
  await apiClient.post('/api/auth/register', request);
}

/**
 * Confirm email address using the token from the confirmation link.
 */
export async function confirmEmail(userId: string, token: string): Promise<void> {
  await apiClient.get('/api/auth/confirm', { params: { userId, token } });
}

/**
 * Resend the email confirmation link.
 */
export async function resendConfirmation(email: string): Promise<void> {
  await apiClient.post('/api/auth/resend-confirmation', null, { params: { email } });
}

/**
 * Check whether the current authenticated user's email is confirmed.
 */
export async function checkEmailConfirmed(): Promise<{ emailConfirmed: boolean }> {
  const { data } = await apiClient.get<{ emailConfirmed: boolean }>('/api/auth/email-confirmed');
  return data;
}

// ── Login & Logout ─────────────────────────────────────────────────────────────

/**
 * Authenticate and receive HTTP-only session cookies (access + refresh).
 */
export async function login(request: LoginRequest): Promise<AuthResponse> {
  const { data } = await apiClient.post<AuthResponse>('/api/auth/login', request);
  return data;
}

/**
 * Logout from the current device/session.
 */
export async function logout(): Promise<void> {
  await apiClient.post('/api/auth/logout');
}

/**
 * Logout from ALL devices simultaneously.
 */
export async function logoutAll(): Promise<{ invalidatedCount: number }> {
  const { data } = await apiClient.post<{ invalidatedCount: number }>('/api/auth/logout-all');
  return data;
}

// ── Current User ───────────────────────────────────────────────────────────────

/**
 * Get the currently authenticated user's profile.
 */
export async function getCurrentUser(): Promise<CurrentUserResponse> {
  const { data } = await apiClient.get<CurrentUserResponse>('/api/auth/me');
  return data;
}

// ── Token Refresh ──────────────────────────────────────────────────────────────

/**
 * Silently re-issue access and refresh tokens using the HTTP-only refresh cookie.
 * Call this when the access token expires (typically on 401 responses).
 */
export async function refreshToken(): Promise<RefreshTokenResponse> {
  const { data } = await apiClient.post<RefreshTokenResponse>('/api/auth/refresh');
  return data;
}

// ── Password Management ────────────────────────────────────────────────────────

/**
 * Initiate forgot-password flow — backend sends a reset link via email.
 * Always returns 200 to prevent email enumeration.
 */
export async function forgotPassword(request: ForgotPasswordRequest): Promise<void> {
  await apiClient.post('/api/auth/forgot-password', request);
}

/**
 * Complete the password reset using the token received via email.
 */
export async function resetPassword(request: ResetPasswordRequest): Promise<void> {
  await apiClient.post('/api/auth/reset-password', request);
}

/**
 * Change password for the currently authenticated user.
 */
export async function changePassword(request: ChangePasswordRequest): Promise<void> {
  await apiClient.post('/api/auth/change-password', request);
}

// ── Sessions ───────────────────────────────────────────────────────────────────

/**
 * List all active sessions for the current user.
 */
export async function getActiveSessions(): Promise<UserSessionsResponse> {
  const { data } = await apiClient.get<UserSessionsResponse>('/api/sessions/active');
  return data;
}

/**
 * Revoke a specific session by ID.
 */
export async function revokeSession(
  request: RevokeSessionRequest,
): Promise<SessionRevocationResponse> {
  const { data } = await apiClient.post<SessionRevocationResponse>('/api/sessions/revoke', request);
  return data;
}

/**
 * Revoke all sessions EXCEPT the current one (sign out other devices).
 */
export async function revokeOtherSessions(): Promise<SessionRevocationResponse> {
  const { data } = await apiClient.post<SessionRevocationResponse>('/api/sessions/revoke-others');
  return data;
}

/**
 * Revoke ALL sessions including the current one (full sign-out).
 */
export async function revokeAllSessions(): Promise<SessionRevocationResponse> {
  const { data } = await apiClient.post<SessionRevocationResponse>('/api/sessions/revoke-all');
  return data;
}
