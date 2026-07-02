/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { type NextRequest, NextResponse } from 'next/server';

const AUTH_COOKIE_NAMES = ['access_token', 'refresh_token'] as const;

const PUBLIC_PATHS = new Set([
  '/',
  '/login',
  '/register',
  '/forgot-password',
  '/reset-password',
  '/verify-email',
]);

function hasSession(request: NextRequest): boolean {
  return AUTH_COOKIE_NAMES.some((name) => {
    const v = request.cookies.get(name)?.value;
    return typeof v === 'string' && v.length > 0;
  });
}

export function proxy(request: NextRequest) {
  const { pathname } = request.nextUrl;

  if (
    pathname.startsWith('/_next') ||
    pathname.startsWith('/favicon') ||
    /\.(?:svg|png|jpg|jpeg|gif|webp|ico|woff2?|webmanifest|json)$/i.test(pathname)
  ) {
    return NextResponse.next();
  }

  const authed = hasSession(request);

  if ((pathname === '/login' || pathname === '/register') && authed) {
    return NextResponse.redirect(new URL('/dashboard', request.url));
  }

  if (PUBLIC_PATHS.has(pathname)) {
    return NextResponse.next();
  }

  if (!authed) {
    const loginUrl = new URL('/login', request.url);
    loginUrl.searchParams.set('next', pathname + request.nextUrl.search);
    return NextResponse.redirect(loginUrl);
  }

  return NextResponse.next();
}

export const config = {
  matcher: ['/((?!_next/static|_next/image).*)'],
};
