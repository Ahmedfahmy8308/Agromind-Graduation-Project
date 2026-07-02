/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useEffect } from 'react';

interface SharedModuleErrorProps {
  error: Error & { digest?: string };
  reset: () => void;
}

export default function SharedModuleError({ error, reset }: SharedModuleErrorProps) {
  useEffect(() => {
    console.error(error);
  }, [error]);

  return (
    <div
      className="flex flex-col items-center justify-center min-h-[60vh] gap-3 p-8 text-center"
      style={{ fontFamily: 'Plus Jakarta Sans, sans-serif' }}
    >
      <p style={{ color: 'rgba(255,255,255,0.8)', fontSize: 16, fontWeight: 600 }}>
        Failed to load this tool
      </p>
      <p style={{ color: 'rgba(255,255,255,0.4)', fontSize: 13 }}>
        An error occurred while rendering.
      </p>
      <button
        onClick={reset}
        style={{
          marginTop: 8,
          padding: '7px 18px',
          borderRadius: 8,
          background: 'linear-gradient(135deg,#3A8C2F,#6EC84A)',
          color: '#fff',
          border: 'none',
          cursor: 'pointer',
          fontSize: 13,
          fontWeight: 500,
        }}
      >
        Try again
      </button>
    </div>
  );
}
