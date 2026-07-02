/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';
import Image from 'next/image';
import { motion } from 'framer-motion';
import { LayoutGrid, MessageSquare, Cpu } from 'lucide-react';
import {
  ONBOARDING_MODULES,
  MODULE_ROUTES,
  CHAT_ROUTES,
  type OnboardingCard,
} from './onboardingData';

/* ── Arrow SVG ───────────────────────────────────────────── */
function ArrowSvg({ color }: { color: string }) {
  return (
    <svg className="ob-arrow-svg" width="48" height="24" viewBox="0 0 48 24" fill="none">
      <path
        d="M2 12H44M38 6L44 12L38 18"
        stroke={color}
        strokeWidth="1.5"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  );
}

/* ── Module Card ─────────────────────────────────────────── */
export function ModuleCard({ card, index }: { card: OnboardingCard; index: number }) {
  const [hovered, setHovered] = useState(false);
  const router = useRouter();

  return (
    <motion.div
      initial={{ opacity: 0, y: 30 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.7, delay: 0.45 + index * 0.15 }}
      onClick={() => router.push(MODULE_ROUTES[card.id] ?? `/models/agriculture/crop-yield`)}
      onMouseEnter={() => setHovered(true)}
      onMouseLeave={() => setHovered(false)}
      className="cursor-pointer"
      style={{ padding: '1px', display: 'flex', flexDirection: 'column' }}
    >
      <div
        style={{
          position: 'relative',
          overflow: 'hidden',
          background: 'rgba(15,35,25,0.4)',
          border: `1px solid rgba(${card.accentColorRgb}, ${hovered ? 0.45 : 0.18})`,
          backdropFilter: 'blur(30px)',
          WebkitBackdropFilter: 'blur(30px)',
          borderRadius: 24,
          boxShadow: hovered
            ? `0 8px 40px -8px rgba(${card.accentColorRgb},0.22),0 2px 8px rgba(0,0,0,0.4)`
            : '0 2px 8px rgba(0,0,0,0.25)',
          transition: 'border-color 0.2s,box-shadow 0.2s,transform 0.2s',
          transform: hovered ? 'translateY(-4px)' : 'translateY(0)',
          display: 'flex',
          flexDirection: 'column',
          flex: 1,
        }}
      >
        {/* Gradient overlay */}
        <div
          aria-hidden
          style={{
            position: 'absolute',
            inset: 0,
            bottom: '40%',
            background:
              'linear-gradient(180deg,rgba(255,255,255,0.08) 0%,rgba(255,255,255,0) 100%)',
            borderRadius: '24px 24px 0 0',
            pointerEvents: 'none',
            zIndex: 0,
          }}
        />
        {/* Content */}
        <div
          className="ob-card-content"
          style={{
            position: 'relative',
            zIndex: 1,
            display: 'flex',
            flexDirection: 'column',
            flex: 1,
            padding: 32,
            boxSizing: 'border-box',
          }}
        >
          {/* Image */}
          <div className="ob-card-img" style={{ paddingBottom: 32 }}>
            <div
              style={{
                position: 'relative',
                width: '100%',
                aspectRatio: '514/321',
                borderRadius: 16,
                overflow: 'hidden',
              }}
            >
              <Image
                src={card.image}
                alt={card.title}
                fill
                sizes="(max-width:768px) 50vw, 530px"
                style={{ objectFit: 'cover' }}
              />
            </div>
          </div>
          {/* Title */}
          <h3
            className="ob-card-title"
            style={{
              margin: '0 0 12px',
              fontFamily: "'DM Sans',sans-serif",
              fontWeight: 700,
              fontSize: 24,
              lineHeight: '32px',
              color: '#FFFFFF',
            }}
          >
            {card.title}
          </h3>
          {/* Description */}
          <p
            className="ob-card-desc"
            style={{
              margin: '0 0 32px',
              fontFamily: "'DM Sans',sans-serif",
              fontWeight: 400,
              fontSize: 15,
              lineHeight: '24px',
              color: 'rgba(255,255,255,0.6)',
            }}
          >
            {card.description}
          </p>
          {/* Tags */}
          <div
            className="ob-card-tags"
            style={{ display: 'flex', flexWrap: 'wrap', gap: 8, marginBottom: 16 }}
          >
            {card.tags.map((tag) => (
              <span
                key={tag}
                style={{
                  display: 'inline-flex',
                  alignItems: 'center',
                  justifyContent: 'center',
                  padding: '6px 12px',
                  background: 'rgba(255,255,255,0.05)',
                  border: `1px solid rgba(${card.accentColorRgb},0.4)`,
                  borderRadius: 9999,
                }}
              >
                <span
                  style={{
                    fontFamily: "'JetBrains Mono',monospace",
                    fontWeight: 700,
                    fontSize: 10,
                    letterSpacing: 1,
                    textTransform: 'uppercase',
                    color: card.accentColor,
                  }}
                >
                  {tag}
                </span>
              </span>
            ))}
          </div>
          {/* Models vs Chat — explicit targets */}
          <div
            className="ob-card-actions"
            style={{
              display: 'flex',
              flexWrap: 'wrap',
              gap: 8,
              marginBottom: 20,
            }}
            onClick={(e) => e.stopPropagation()}
          >
            <button
              type="button"
              onClick={() =>
                router.push(MODULE_ROUTES[card.id] ?? '/models/agriculture/crop-yield')
              }
              style={{
                flex: '1 1 120px',
                display: 'inline-flex',
                alignItems: 'center',
                justifyContent: 'center',
                gap: 6,
                padding: '10px 14px',
                borderRadius: 12,
                border: `1px solid rgba(${card.accentColorRgb},0.45)`,
                background: 'rgba(255,255,255,0.06)',
                color: '#FFFFFF',
                fontFamily: "'DM Sans',sans-serif",
                fontWeight: 600,
                fontSize: 13,
                cursor: 'pointer',
              }}
            >
              <Cpu size={15} style={{ color: card.accentColor }} />
              Models &amp; tools
            </button>
            <button
              type="button"
              onClick={() => router.push(CHAT_ROUTES[card.id] ?? '/chat/agriculture')}
              style={{
                flex: '1 1 120px',
                display: 'inline-flex',
                alignItems: 'center',
                justifyContent: 'center',
                gap: 6,
                padding: '10px 14px',
                borderRadius: 12,
                border: 'none',
                background: `linear-gradient(135deg, rgba(${card.accentColorRgb},0.35) 0%, rgba(${card.accentColorRgb},0.12) 100%)`,
                color: '#FFFFFF',
                fontFamily: "'DM Sans',sans-serif",
                fontWeight: 600,
                fontSize: 13,
                cursor: 'pointer',
              }}
            >
              <MessageSquare size={15} style={{ color: card.accentColor }} />
              AI Chat
            </button>
          </div>
          {/* Footer — always in flow, never absolute */}
          <div
            className="ob-card-footer"
            style={{
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'space-between',
              marginTop: 'auto',
            }}
          >
            <span
              className="ob-card-engine"
              style={{
                fontFamily: "'JetBrains Mono',monospace",
                fontWeight: 400,
                fontSize: 10,
                letterSpacing: 2,
                textTransform: 'uppercase',
                color: 'rgba(255,255,255,0.3)',
              }}
            >
              {card.aiEngine}
            </span>
            <div
              className="ob-card-arrow"
              style={{
                transition: 'transform 0.25s ease',
                transform: hovered ? 'translateX(4px)' : 'translateX(0)',
              }}
            >
              <ArrowSvg color={card.accentColor} />
            </div>
          </div>
        </div>
      </div>
    </motion.div>
  );
}

/* ── Full Dashboard Button ───────────────────────────────── */
export function FullDashboardButton() {
  const [hovered, setHovered] = useState(false);
  const router = useRouter();
  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.7, delay: 1.05 }}
      className="ob-btn-wrap"
      style={{ paddingTop: 140, paddingBottom: 64 }}
    >
      <div
        className="ob-btn-outer"
        onMouseEnter={() => setHovered(true)}
        onMouseLeave={() => setHovered(false)}
        onClick={() => router.push('/dashboard')}
        style={{
          borderRadius: 9999,
          padding: 2,
          cursor: 'pointer',
          background: hovered
            ? 'linear-gradient(90deg,#3A8C2F 0%,#83B5B5 35%,#C06722 70%,#B78462 100%)'
            : 'linear-gradient(90deg,rgba(58,140,47,0.5) 0%,rgba(131,181,181,0.4) 35%,rgba(192,103,34,0.4) 70%,rgba(183,132,98,0.4) 100%)',
          transition: 'all 0.35s ease',
        }}
      >
        <button
          id="explore-full-dashboard"
          className="ob-btn"
          style={{
            display: 'flex',
            flexDirection: 'row',
            justifyContent: 'center',
            alignItems: 'center',
            gap: 10,
            height: 46,
            background: 'rgba(10,31,18,0.81)',
            borderRadius: 9999,
            border: 'none',
            cursor: 'pointer',
          }}
        >
          <LayoutGrid size={13} style={{ color: 'rgba(255,255,255,0.9)', flexShrink: 0 }} />
          <span
            className="ob-btn-text"
            style={{
              fontFamily: "'DM Sans',sans-serif",
              fontWeight: 500,
              fontSize: 14,
              letterSpacing: '0.4px',
              color: '#FFFFFF',
            }}
          >
            Explore Full Platform Dashboard
          </span>
        </button>
      </div>
    </motion.div>
  );
}

export { ONBOARDING_MODULES };
