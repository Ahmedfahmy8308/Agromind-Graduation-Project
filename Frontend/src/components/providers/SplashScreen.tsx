/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useEffect, useState } from 'react';
import Image from 'next/image';
import { TractorIcon, TemperatureIcon, WaterWavesIcon, ThunderboltIcon } from './SplashIcons';

const ICONS = [
  { id: 'tractor', Icon: TractorIcon, delay: 150 },
  { id: 'temp', Icon: TemperatureIcon, delay: 250 },
  { id: 'water', Icon: WaterWavesIcon, delay: 350 },
  { id: 'bolt', Icon: ThunderboltIcon, delay: 450 },
];

export default function SplashScreen({ onFinish }: { onFinish: () => void }) {
  const [visible, setVisible] = useState<Set<string>>(new Set());
  const [exiting, setExiting] = useState(false);

  useEffect(() => {
    const t: ReturnType<typeof setTimeout>[] = [];
    ICONS.forEach(({ id, delay }) =>
      t.push(setTimeout(() => setVisible((p) => new Set([...p, id])), delay)),
    );
    t.push(setTimeout(() => setExiting(true), 1100));
    t.push(setTimeout(() => onFinish(), 1700));
    return () => t.forEach(clearTimeout);
  }, [onFinish]);

  return (
    <div
      aria-hidden
      className="fixed inset-0 z-[9999] flex items-center justify-center overflow-hidden"
      style={{
        background: '#0A1F12',
        opacity: exiting ? 0 : 1,
        transition: 'opacity 0.7s ease-in-out',
        pointerEvents: exiting ? 'none' : 'all',
      }}
    >
      {/* Background glows */}
      <div
        aria-hidden
        style={{
          position: 'absolute',
          width: 384,
          height: 384,
          left: -158,
          top: -120,
          background: 'rgba(58,140,47,0.05)',
          filter: 'blur(32px)',
          borderRadius: 9999,
        }}
      />
      <div
        aria-hidden
        style={{
          position: 'absolute',
          width: 384,
          height: 384,
          right: -183,
          bottom: -210,
          background: 'rgba(26,191,161,0.05)',
          filter: 'blur(32px)',
          borderRadius: 9999,
        }}
      />
      <div
        aria-hidden
        style={{
          position: 'absolute',
          width: 601,
          height: 617,
          left: 'calc(50% - 300px)',
          top: 'calc(50% - 309px)',
          background:
            'radial-gradient(70.71% 70.71% at 50% 50%, rgba(58,140,47,0.15) 0%, rgba(26,191,161,0.1) 40%, rgba(26,191,161,0) 70%)',
          filter: 'blur(32px)',
          borderRadius: 9999,
        }}
      />
      {/* Content */}
      <div className="relative z-10 flex flex-col items-center gap-0">
        <div style={{ animation: 'splashFadeUp 0.8s ease-out 0.1s both' }}>
          <Image
            src="/logo.svg"
            alt="AgroMind"
            width={140}
            height={36}
            style={{
              transform: 'scale(1.7)',
              transformOrigin: 'center',
            }}
          />
        </div>
        <p
          style={{
            fontFamily: "'DM Sans',sans-serif",
            fontWeight: 500,
            fontSize: 14,
            color: '#8FA898',
            letterSpacing: '0.02em',
            marginTop: 4,
            animation: 'splashFadeUp 0.8s ease-out 0.3s both',
          }}
        >
          Precision Farming Intelligence
        </p>
        <div className="flex items-center gap-4 mt-12" style={{ minHeight: 40 }}>
          {ICONS.map(({ id, Icon }) => (
            <div
              key={id}
              style={{
                opacity: visible.has(id) ? 1 : 0,
                transform: visible.has(id)
                  ? 'scale(1) translateY(0)'
                  : 'scale(0.5) translateY(8px)',
                transition:
                  'opacity 0.45s cubic-bezier(0.34,1.56,0.64,1), transform 0.45s cubic-bezier(0.34,1.56,0.64,1)',
                filter: visible.has(id) ? 'drop-shadow(0 0 8px rgba(74,222,128,0.4))' : 'none',
              }}
            >
              <Icon />
            </div>
          ))}
        </div>
      </div>
      <style>{`@keyframes splashFadeUp { from { opacity:0; transform:translateY(14px); } to { opacity:1; transform:translateY(0); } }`}</style>
    </div>
  );
}
