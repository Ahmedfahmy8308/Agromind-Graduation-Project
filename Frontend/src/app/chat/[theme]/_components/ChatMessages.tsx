/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useEffect, useRef, useState } from 'react';
import { Bot, User } from 'lucide-react';
import type { ChatTheme } from '@/lib/themes/chat-themes';
import type { ChatMessage } from '@/lib/types';
import { SimpleMarkdownBlock } from '@/components/shared/SimpleMarkdownBlock';

function TypewriterBlock({ text }: { text: string }) {
  const [displayedText, setDisplayedText] = useState('');
  const intervalRef = useRef<ReturnType<typeof setInterval> | null>(null);

  useEffect(() => {
    // Clearing the interval before resetting state avoids cascading renders:
    // the setState below is intentional to reset animation when `text` changes.
    if (intervalRef.current !== null) {
      clearInterval(intervalRef.current);
      intervalRef.current = null;
    }
    // eslint-disable-next-line react-hooks/set-state-in-effect
    setDisplayedText('');

    let index = 0;
    const totalLength = text.length;

    // Balanced writing rate for a smooth, natural typing flow
    let step = 2;
    let speed = 25; // ms per tick

    if (totalLength > 800) {
      step = 6;
      speed = 15;
    } else if (totalLength > 300) {
      step = 4;
      speed = 20;
    }

    intervalRef.current = setInterval(() => {
      index = Math.min(totalLength, index + step);
      setDisplayedText(text.slice(0, index));
      if (index >= totalLength) {
        if (intervalRef.current !== null) {
          clearInterval(intervalRef.current);
          intervalRef.current = null;
        }
      }
    }, speed);

    return () => {
      if (intervalRef.current !== null) {
        clearInterval(intervalRef.current);
        intervalRef.current = null;
      }
    };
  }, [text]);

  return <SimpleMarkdownBlock markdown={displayedText} />;
}

interface Props {
  theme: ChatTheme;
  messages: ChatMessage[];
  isLoading?: boolean;
}

export default function ChatMessages({ theme, messages, isLoading }: Props) {
  const bottomRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    bottomRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [messages, isLoading]);

  return (
    <div
      style={{
        flex: 1,
        overflowY: 'auto',
        padding: '24px 16px',
        display: 'flex',
        flexDirection: 'column',
        gap: 16,
        maxWidth: 768,
        width: '100%',
        margin: '0 auto',
        boxSizing: 'border-box',
      }}
      className="chat-messages-scroll chat-messages-container"
    >
      {messages.map((msg, idx) => {
        const isAi = msg.role === 'ai';

        return (
          <div
            key={idx}
            style={{
              display: 'flex',
              flexDirection: isAi ? 'row' : 'row-reverse',
              alignItems: 'flex-end',
              gap: 10,
            }}
          >
            {/* Avatar */}
            <div
              style={{
                width: 32,
                height: 32,
                borderRadius: '50%',
                background: isAi ? theme.aiAvatarBg : theme.userAvatarBg,
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                flexShrink: 0,
              }}
            >
              {isAi ? <Bot size={16} color="#FFFFFF" /> : <User size={16} color="#FFFFFF" />}
            </div>

            {/* Bubble */}
            <div
              className="chat-bubble"
              style={{
                maxWidth: '75%',
                padding: '12px 16px',
                borderRadius: isAi ? '18px 18px 18px 4px' : '18px 18px 4px 18px',
                background: isAi ? theme.aiBubbleBg : theme.userBubbleBg,
                border: isAi
                  ? theme.aiBubbleBorder
                    ? `1px solid ${theme.aiBubbleBorder}`
                    : undefined
                  : theme.userBubbleBorder
                  ? `1px solid ${theme.userBubbleBorder}`
                  : undefined,
                boxShadow: '0 2px 8px rgba(0,0,0,0.15)',
              }}
            >
              <div
                dir="auto"
                style={{
                  fontFamily: "'DM Sans', 'Inter', sans-serif",
                  fontWeight: 400,
                  fontSize: 13,
                  lineHeight: '21px',
                  color: isAi ? theme.aiMessageTextColor : theme.userMessageTextColor,
                }}
              >
                {isAi && msg.animate ? (
                  <TypewriterBlock text={msg.text} />
                ) : (
                  <SimpleMarkdownBlock markdown={msg.text} />
                )}
              </div>
            </div>
          </div>
        );
      })}

      {/* Typing/Loading Bubble */}
      {isLoading && (
        <div
          style={{
            display: 'flex',
            flexDirection: 'row',
            alignItems: 'flex-end',
            gap: 10,
          }}
        >
          {/* Avatar */}
          <div
            style={{
              width: 32,
              height: 32,
              borderRadius: '50%',
              background: theme.aiAvatarBg,
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              flexShrink: 0,
            }}
          >
            <Bot size={16} color="#FFFFFF" />
          </div>

          {/* Bubble with typing animation dots */}
          <div
            className="chat-bubble"
            style={{
              padding: '12px 16px',
              borderRadius: '18px 18px 18px 4px',
              background: theme.aiBubbleBg,
              border: theme.aiBubbleBorder ? `1px solid ${theme.aiBubbleBorder}` : undefined,
              boxShadow: '0 2px 8px rgba(0,0,0,0.15)',
              display: 'flex',
              alignItems: 'center',
              gap: 5,
            }}
          >
            {[0, 1, 2].map((i) => (
              <span
                key={i}
                style={{
                  width: 6,
                  height: 6,
                  borderRadius: '50%',
                  background: theme.aiMessageTextColor,
                  display: 'inline-block',
                  animation: `chatDot 1.2s ease-in-out ${i * 0.2}s infinite`,
                  opacity: 0.7,
                }}
              />
            ))}
          </div>
        </div>
      )}

      <div ref={bottomRef} />

      <style>{`
        .chat-messages-scroll::-webkit-scrollbar {
          width: 4px;
        }
        .chat-messages-scroll::-webkit-scrollbar-track {
          background: transparent;
        }
        .chat-messages-scroll::-webkit-scrollbar-thumb {
          background: rgba(255,255,255,0.15);
          border-radius: 2px;
        }
        @keyframes chatDot {
          0%, 80%, 100% { transform: scale(0.6); opacity: 0.4; }
          40% { transform: scale(1); opacity: 1; }
        }
        @media (max-width: 767px) {
          .chat-messages-container {
            padding: 16px 12px !important;
          }
          /* Wider bubbles on narrow screens */
          .chat-bubble {
            max-width: 88% !important;
          }
        }
      `}</style>
    </div>
  );
}
