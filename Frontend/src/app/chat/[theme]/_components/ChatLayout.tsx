/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState, useCallback, useLayoutEffect, useEffect } from 'react';
import { motion } from 'framer-motion';
import ChatSidebar from './ChatSidebar';
import ChatMobileHeader from './ChatMobileHeader';
import ChatWelcome from './ChatWelcome';
import ChatMessages from './ChatMessages';
import ChatInput from './ChatInput';
import type { ChatTheme } from '@/lib/themes/chat-themes';
import type { ChatMessage } from '@/lib/types';
import type { ConversationHistory, ConversationResponse } from '@/lib/types/LLM';
import { createConversation, sendMessage, getConversations, getConversation, deleteConversation } from '@/lib/api/LLM';

interface Props {
  theme: ChatTheme;
}

function historyToMessages(h: ConversationHistory): ChatMessage[] {
  const out: ChatMessage[] = [];
  for (const m of h.messages) {
    const u = (m.userMessage ?? '').trim();
    const b = (m.botResponse ?? '').trim();
    if (u) out.push({ role: 'user', text: u });
    if (b) out.push({ role: 'ai', text: b });
  }
  return out;
}

export default function ChatLayout({ theme }: Props) {
  const [collapsed, setCollapsed] = useState(false);
  const [mobileOpen, setMobileOpen] = useState(false);
  const [messages, setMessages] = useState<ChatMessage[]>([]);
  const [conversationId, setConversationId] = useState<string | null>(null);
  const [isLoading, setIsLoading] = useState(false);
  const [conversations, setConversations] = useState<ConversationResponse[]>([]);

  useLayoutEffect(() => {
    document.body.style.background = theme.sidebarBg;
  }, [theme.sidebarBg]);

  useEffect(() => {
    let cancelled = false;
    getConversations()
      .then((list) => {
        if (cancelled) return;
        const filtered = list.filter(
          (c) => (c.moduleContext || '').toLowerCase() === theme.id.toLowerCase(),
        );
        setConversations(filtered);
      })
      .catch(() => {
        if (!cancelled) setConversations([]);
      });
    return () => {
      cancelled = true;
    };
  }, [theme.id]);

  const handleNewChat = useCallback(() => {
    setConversationId(null);
    setMessages([]);
  }, []);

  const handleSelectConversation = useCallback(async (id: string) => {
    try {
      const hist = await getConversation(id);
      setConversationId(id);
      setMessages(historyToMessages(hist));
      setMobileOpen(false);
    } catch {
      const fail: ChatMessage = {
        role: 'ai',
        text: 'Could not load this conversation.',
      };
      setMessages([fail]);
    }
  }, []);

  const handleDeleteConversation = useCallback(
    async (id: string) => {
      try {
        await deleteConversation(id);
        setConversations((prev) => prev.filter((x) => x.id !== id));
        if (conversationId === id) {
          setConversationId(null);
          setMessages([]);
        }
      } catch {
        alert('Could not delete conversation.');
      }
    },
    [conversationId],
  );

  const handleSend = useCallback(
    async (text: string) => {
      const userMsg: ChatMessage = { role: 'user', text };
      setMessages((prev) => [...prev, userMsg]);
      setIsLoading(true);

      try {
        let convoId = conversationId;
        if (!convoId) {
          const convo = await createConversation({
            moduleContext: theme.id,
            title: text.slice(0, 80),
          });
          convoId = convo.id;
          setConversationId(convoId);
          setConversations((prev) => {
            const rest = prev.filter((x) => x.id !== convo.id);
            return [convo, ...rest];
          });
        }

        const response = await sendMessage({
          conversationId: convoId,
          userMessage: text,
          moduleContext: theme.id,
          messageType: 'text',
        });

        const aiMsg: ChatMessage = {
          role: 'ai',
          text: response.botResponse ?? 'The assistant did not return a response.',
          animate: true,
        };
        setMessages((prev) => [...prev, aiMsg]);
      } catch (error: unknown) {
        const failMsg: ChatMessage = {
          role: 'ai',
          text:
            error instanceof Error
              ? `Unable to connect to chat: ${error.message}`
              : 'Unable to connect to chat.',
        };
        setMessages((prev) => [...prev, failMsg]);
      } finally {
        setIsLoading(false);
      }
    },
    [conversationId, theme.id],
  );

  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.7, ease: [0.22, 1, 0.36, 1] }}
      className="chat-root"
      style={{
        display: 'flex',
        flexDirection: 'row',
        height: '100vh',
        width: '100%',
        overflow: 'hidden',
        background: '#F8FAF8',
      }}
    >
      <motion.div
        initial={{ x: -40, opacity: 0 }}
        animate={{ x: 0, opacity: 1 }}
        transition={{ duration: 0.7, ease: [0.22, 1, 0.36, 1] }}
        style={{ display: 'contents' }}
      >
        <ChatSidebar
          theme={theme}
          collapsed={collapsed}
          onToggleCollapse={() => setCollapsed((c) => !c)}
          mobileOpen={mobileOpen}
          onMobileClose={() => setMobileOpen(false)}
          conversations={conversations}
          activeConversationId={conversationId}
          onSelectConversation={handleSelectConversation}
          onNewChat={handleNewChat}
          onDeleteConversation={handleDeleteConversation}
        />
      </motion.div>

      <motion.main
        initial={{ x: 40, opacity: 0 }}
        animate={{ x: 0, opacity: 1 }}
        transition={{ duration: 0.7, delay: 0.08, ease: [0.22, 1, 0.36, 1] }}
        style={{
          flex: 1,
          display: 'flex',
          flexDirection: 'column',
          height: '100%',
          background: theme.mainBg,
          borderLeft: `1px solid ${theme.mainBorder}`,
          overflow: 'hidden',
          position: 'relative',
          minWidth: 0,
        }}
        className="chat-main-area"
      >
        <div className="chat-mobile-header-wrap">
          <ChatMobileHeader theme={theme} onMenuOpen={() => setMobileOpen(true)} />
        </div>

        {messages.length === 0 && !isLoading ? (
          <ChatWelcome theme={theme} />
        ) : (
          <div
            style={{
              flex: 1,
              display: 'flex',
              flexDirection: 'column',
              overflow: 'hidden',
              minHeight: 0,
            }}
          >
            <ChatMessages theme={theme} messages={messages} isLoading={isLoading} />
          </div>
        )}

        <motion.div
          initial={{ y: 30, opacity: 0 }}
          animate={{ y: 0, opacity: 1 }}
          transition={{ duration: 0.7, delay: 0.18, ease: [0.22, 1, 0.36, 1] }}
        >
          <ChatInput theme={theme} onSend={handleSend} disabled={isLoading} />
        </motion.div>
      </motion.main>

      <style>{`
        .delete-convo-btn {
          opacity: 0;
          transition: opacity 0.2s ease, color 0.2s ease;
        }
        .sidebar-convo-item:hover .delete-convo-btn {
          opacity: 1;
        }
        .delete-convo-btn:hover {
          color: #EF5350 !important;
        }
        @media (max-width: 767px) {
          .chat-mobile-header-wrap {
            display: flex !important;
            flex-direction: column;
          }
          .chat-main-area {
            border-left: none !important;
          }
          .chat-loading {
            padding: 0 16px 8px !important;
          }
          .chat-root {
            height: 100dvh !important;
          }
          .delete-convo-btn {
            opacity: 1 !important;
          }
        }
        @media (min-width: 768px) {
          .chat-mobile-header-wrap {
            display: none !important;
          }
        }
        @keyframes chatDot {
          0%, 80%, 100% { transform: scale(0.6); opacity: 0.4; }
          40% { transform: scale(1); opacity: 1; }
        }
      `}</style>
    </motion.div>
  );
}
