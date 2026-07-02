/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';
import { useEffect } from 'react';
import Link from 'next/link';

export default function GlobalError({
  error,
  reset,
}: {
  error: Error & { digest?: string };
  reset: () => void;
}) {
  useEffect(() => {
    console.error(error);
  }, [error]);

  return (
    <div
      style={{
        minHeight: '100vh',
        display: 'flex',
        flexDirection: 'column',
        alignItems: 'center',
        justifyContent: 'center',
        background: '#0A1F12',
        gap: '16px',
        padding: '2rem',
        textAlign: 'center',
        fontFamily: 'Plus Jakarta Sans, sans-serif',
      }}
    >
      <p style={{ color: 'rgba(255,255,255,0.85)', fontSize: '18px', fontWeight: 600 }}>
        Something went wrong
      </p>
      <p style={{ color: 'rgba(255,255,255,0.45)', fontSize: '14px', maxWidth: 360 }}>
        An unexpected error occurred. Please try again or return to the home page.
      </p>
      <div style={{ display: 'flex', gap: '12px', marginTop: '8px' }}>
        <button
          onClick={reset}
          style={{
            padding: '8px 20px',
            borderRadius: '8px',
            background: 'linear-gradient(135deg,#3A8C2F,#6EC84A)',
            color: '#fff',
            border: 'none',
            cursor: 'pointer',
            fontSize: '14px',
            fontWeight: 500,
          }}
        >
          Try again
        </button>
        <Link
          href="/"
          style={{
            padding: '8px 20px',
            borderRadius: '8px',
            border: '1px solid rgba(255,255,255,0.15)',
            color: 'rgba(255,255,255,0.7)',
            fontSize: '14px',
            fontWeight: 500,
            textDecoration: 'none',
          }}
        >
          Go home
        </Link>
      </div>
    </div>
  );
}
