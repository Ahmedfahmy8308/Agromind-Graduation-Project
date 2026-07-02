/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Auth Module — Types ────────────────────────────────────────────────────────

// ── Requests ──────────────────────────────────────────────────────────────────

export interface RegisterRequest {
  firstName: string;
  lastName: string;
  email: string;
  password: string;
  phoneNumber?: string;
}

export interface LoginRequest {
  email: string;
  password: string;
  rememberMe?: boolean;
}

export interface ForgotPasswordRequest {
  email: string;
}

export interface ResetPasswordRequest {
  email: string;
  token: string;
  newPassword: string;
  confirmPassword: string;
}

export interface ChangePasswordRequest {
  oldPassword: string;
  newPassword: string;
  confirmPassword: string;
}

// ── Responses ─────────────────────────────────────────────────────────────────

export interface AuthResponse {
  userId: string;
  username: string;
  firstName: string;
  lastName: string;
  email: string;
  /** Always null — token is set via HTTP-only cookie */
  token: string | null;
  /** Always null — token is set via HTTP-only cookie */
  refreshToken: string | null;
  expiresAt: string;
  role: string;
  sessionsInvalidated: boolean;
  lastLoginDate: string | null;
  sessionId: string;
  activeSessionsCount: number;
  isNewSession: boolean;
  currentDeviceName: string | null;
  currentLocation: string | null;
}

export interface CurrentUserResponse {
  userId: string;
  username: string;
  firstName: string;
  lastName: string;
  email: string;
  role: string;
}

export interface RefreshTokenResponse {
  userId: string | null;
  firstName: string | null;
  lastName: string | null;
  email: string | null;
  role: string;
  sessionId: string;
  expiresAt: string;
  refreshedAt: string;
}

// ── Sessions ──────────────────────────────────────────────────────────────────

export interface SessionInfo {
  sessionId: string;
  ipAddress: string | null;
  location: string | null;
  deviceName: string | null;
  browser: string | null;
  operatingSystem: string | null;
  createdAt: string;
  lastUsedAt: string;
  isCurrent: boolean;
  isActive: boolean;
}

export interface UserSessionsResponse {
  sessions: SessionInfo[];
  totalActiveSessions: number;
  currentSessionId: string;
}

export interface RevokeSessionRequest {
  sessionId: string;
  reason?: string;
}

export interface SessionRevocationResponse {
  success: boolean;
  sessionId: string;
  message: string;
  revokedSessionsCount: number;
}
