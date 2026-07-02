/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import Link from 'next/link';
import Image from 'next/image';
import { motion } from 'framer-motion';
import { MessageSquare } from 'lucide-react';
import { CHAT_THEMES, type ChatThemeId } from '@/lib/themes/chat-themes';

const ORDER: ChatThemeId[] = ['agriculture', 'aquaculture', 'weather', 'energy'];

export default function ChatThemePickerPage() {
  return (
    <div
      style={{
        minHeight: '100vh',
        background: '#03160A',
        padding: 'clamp(24px,5vw,48px)',
        boxSizing: 'border-box',
      }}
    >
      <div style={{ maxWidth: 960, margin: '0 auto' }}>
        <motion.div
          initial={{ opacity: 0, y: 12 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.5 }}
          style={{ textAlign: 'center', marginBottom: 'clamp(28px,5vw,48px)' }}
        >
          <Link
            href="/onboarding"
            style={{ display: 'inline-flex', marginBottom: 20, opacity: 0.85 }}
          >
            <Image src="/logo.svg" alt="AgroMind" width={120} height={96} />
          </Link>
          <h1
            style={{
              margin: 0,
              fontFamily: "'Playfair Display', serif",
              fontWeight: 400,
              fontSize: 'clamp(26px,4vw,40px)',
              color: '#FFFFFF',
            }}
          >
            Choose your AI assistant
          </h1>
          <p
            style={{
              margin: '12px 0 0',
              fontFamily: "'DM Sans', sans-serif",
              fontSize: 15,
              color: 'rgba(255,255,255,0.55)',
              maxWidth: 520,
              marginLeft: 'auto',
              marginRight: 'auto',
              lineHeight: 1.5,
            }}
          >
            Four themed advisors — same LLM pipeline, different knowledge focus. Pick one to open
            the chat workspace.
          </p>
        </motion.div>

        <div
          style={{
            display: 'grid',
            gridTemplateColumns: 'repeat(auto-fill, minmax(200px, 1fr))',
            gap: 'clamp(12px,3vw,20px)',
          }}
        >
          {ORDER.map((id, i) => {
            const t = CHAT_THEMES[id];
            return (
              <motion.div
                key={id}
                initial={{ opacity: 0, y: 16 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ duration: 0.45, delay: 0.08 * i }}
              >
                <Link
                  href={`/chat/${id}`}
                  style={{
                    display: 'block',
                    textDecoration: 'none',
                    borderRadius: 20,
                    overflow: 'hidden',
                    border: '1px solid rgba(255,255,255,0.12)',
                    background: 'rgba(15,35,25,0.45)',
                    backdropFilter: 'blur(12px)',
                    padding: '22px 20px',
                    height: '100%',
                    boxSizing: 'border-box',
                    transition: 'border-color 0.2s, transform 0.2s',
                  }}
                >
                  <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 10 }}>
                    <div
                      style={{
                        width: 40,
                        height: 40,
                        borderRadius: 12,
                        background: t.newChatGradient,
                        display: 'flex',
                        alignItems: 'center',
                        justifyContent: 'center',
                      }}
                    >
                      <MessageSquare size={18} color="#fff" />
                    </div>
                    <span
                      style={{
                        fontFamily: "'Plus Jakarta Sans', sans-serif",
                        fontWeight: 700,
                        fontSize: 16,
                        color: '#FFFFFF',
                      }}
                    >
                      {t.aiLabel}
                    </span>
                  </div>
                  <p
                    style={{
                      margin: 0,
                      fontFamily: "'Inter', sans-serif",
                      fontSize: 13,
                      lineHeight: 1.5,
                      color: 'rgba(255,255,255,0.55)',
                    }}
                  >
                    {t.welcomeSubtitle.slice(0, 120)}
                    {t.welcomeSubtitle.length > 120 ? '…' : ''}
                  </p>
                </Link>
              </motion.div>
            );
          })}
        </div>

        <p
          style={{
            textAlign: 'center',
            marginTop: 36,
            fontFamily: "'Inter', sans-serif",
            fontSize: 13,
            color: 'rgba(255,255,255,0.4)',
          }}
        >
          <Link
            href="/dashboard"
            style={{ color: '#6EC84A', textDecoration: 'none', fontWeight: 600 }}
          >
            Back to dashboard
          </Link>
        </p>
      </div>
    </div>
  );
}
