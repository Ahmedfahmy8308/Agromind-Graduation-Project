/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';
import { useEffect } from 'react';

export default function ChatError({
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
        display: 'flex',
        flexDirection: 'column',
        alignItems: 'center',
        justifyContent: 'center',
        minHeight: '100vh',
        gap: '12px',
        padding: '2rem',
        textAlign: 'center',
        fontFamily: 'Plus Jakarta Sans, sans-serif',
        background: '#0A1F12',
      }}
    >
      <p style={{ color: 'rgba(255,255,255,0.8)', fontSize: '16px', fontWeight: 600 }}>
        Chat failed to load
      </p>
      <p style={{ color: 'rgba(255,255,255,0.4)', fontSize: '13px' }}>
        An unexpected error occurred.
      </p>
      <button
        onClick={reset}
        style={{
          marginTop: '8px',
          padding: '7px 18px',
          borderRadius: '8px',
          background: 'linear-gradient(135deg,#3A8C2F,#6EC84A)',
          color: '#fff',
          border: 'none',
          cursor: 'pointer',
          fontSize: '13px',
          fontWeight: 500,
        }}
      >
        Try again
      </button>
    </div>
  );
}
