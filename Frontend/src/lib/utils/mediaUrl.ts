/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
/** Core API origin (static files like /uploads/... are served here, not on Next). */
export function getApiBaseUrl(): string {
  return (process.env.NEXT_PUBLIC_API_URL ?? 'http://localhost:5000').replace(/\/$/, '');
}

/**
 * Turn a stored relative upload path (e.g. /uploads/agriculture/...) into a full URL for <img src>.
 */
export function resolveBackendAssetUrl(url: string | null | undefined): string | null {
  if (url == null || url === '') return null;
  const u = url.trim();
  if (u.startsWith('http://') || u.startsWith('https://')) return u;
  const base = getApiBaseUrl();
  if (u.startsWith('/')) return `${base}${u}`;
  return `${base}/${u}`;
}
