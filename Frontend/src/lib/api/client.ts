/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Axios base client ────────────────────────────────────────────────────────
// All module-specific API functions import this singleton.

import axios, { type AxiosError, type AxiosResponse, type InternalAxiosRequestConfig } from 'axios';

const getApiBaseUrl = (): string => {
  // Client-side dynamic resolution based on browser location
  if (typeof window !== 'undefined') {
    const hostname = window.location.hostname;
    if (hostname.includes('agromind.ufuq-tech.com')) {
      return (
        process.env.NEXT_PUBLIC_API_URL_SERVER || 'https://agromind.ufuq-tech.com/backend/core'
      );
    }
    if (hostname === 'localhost' || hostname === '127.0.0.1') {
      return process.env.NEXT_PUBLIC_API_URL_LOCAL || 'http://localhost:5000';
    }
  }

  // Server-side rendering (SSR) fallback
  return (
    process.env.NEXT_PUBLIC_API_URL ||
    process.env.NEXT_PUBLIC_API_URL_LOCAL ||
    'http://localhost:5000'
  );
};

export const API_BASE_URL = getApiBaseUrl();

const apiClient = axios.create({
  baseURL: API_BASE_URL,
  withCredentials: true, // send HttpOnly auth cookie automatically
  headers: {
    'Content-Type': 'application/json',
  },
});

function extractErrorMessage(error: AxiosError): string {
  const d = error.response?.data as Record<string, unknown> | string | undefined;
  if (typeof d === 'string' && d.trim()) return d;
  if (d && typeof d === 'object') {
    const msg = d.message ?? d.title ?? d.detail;
    if (typeof msg === 'string' && msg.trim()) return msg;
    if (Array.isArray((d as { errors?: unknown }).errors)) {
      const first = (d as { errors: { message?: string }[] }).errors[0];
      if (first?.message) return first.message;
    }
  }
  return error.message || 'An unexpected error occurred.';
}

/** Avoid circular import with Auth module — refresh uses a bare axios call (same cookies). */
async function refreshSessionCookies(): Promise<void> {
  await axios.post(
    `${API_BASE_URL.replace(/\/$/, '')}/api/auth/refresh`,
    {},
    { withCredentials: true },
  );
}

let refreshPromise: Promise<void> | null = null;

// ── Request interceptor — attach Bearer token if stored ───────────────────────
apiClient.interceptors.request.use((config: InternalAxiosRequestConfig) => {
  // Let the browser set multipart boundaries automatically for FormData uploads.
  if (typeof FormData !== 'undefined' && config.data instanceof FormData) {
    delete config.headers['Content-Type'];
  }

  if (typeof window !== 'undefined') {
    const token = localStorage.getItem('agromind_token');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
  }
  return config;
});

// ── Response interceptor — unwrap ApiResponse<T>, refresh on 401 once ─────────
apiClient.interceptors.response.use(
  (response: AxiosResponse) => {
    const payload = response.data;
    if (payload && typeof payload === 'object' && 'success' in payload && 'data' in payload) {
      response.data = payload.data ?? payload;
    }
    return response;
  },
  async (error: AxiosError) => {
    const original = error.config as InternalAxiosRequestConfig & { _retry?: boolean };
    const status = error.response?.status;

    if (status === 401 && original && !original._retry && typeof window !== 'undefined') {
      const url = original.url ?? '';
      const skip = /\/api\/auth\/(login|register|refresh|forgot-password|reset-password)/i.test(
        url,
      );
      if (!skip) {
        original._retry = true;
        try {
          if (!refreshPromise) {
            refreshPromise = refreshSessionCookies().finally(() => {
              refreshPromise = null;
            });
          }
          await refreshPromise;
          return apiClient(original);
        } catch {
          localStorage.removeItem('agromind_token');
        }
      }
    }

    return Promise.reject(new Error(extractErrorMessage(error)));
  },
);

export default apiClient;
