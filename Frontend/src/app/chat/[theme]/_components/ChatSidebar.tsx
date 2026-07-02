/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useMemo, useCallback, useState } from 'react';
import { useRouter } from 'next/navigation';
import Image from 'next/image';
import {
  Plus,
  Search,
  Clock,
  MessageSquare,
  Home,
  LogOut,
  ChevronLeft,
  ChevronRight,
  LayoutGrid,
  Cpu,
  Trash2,
} from 'lucide-react';
import type { ChatTheme } from '@/lib/themes/chat-themes';
import type { ConversationResponse } from '@/lib/types/LLM';
import { SidebarShell } from '@/components/shared/SidebarShell';
import { DeleteConfirmDialog } from '@/components/shared/DeleteConfirmDialog';
import { logout } from '@/lib/api/Auth';

interface Props {
  theme: ChatTheme;
  collapsed: boolean;
  onToggleCollapse: () => void;
  mobileOpen: boolean;
  onMobileClose: () => void;
  conversations: ConversationResponse[];
  activeConversationId: string | null;
  onSelectConversation: (id: string) => void;
  onNewChat: () => void;
  onDeleteConversation: (id: string) => void;
}

function ChatSidebarInner({
  theme,
  collapsed,
  onToggleCollapse,
  conversations,
  activeConversationId,
  onSelectConversation,
  onNewChat,
  onDeleteConversation,
}: Omit<Props, 'mobileOpen' | 'onMobileClose'>) {
  const router = useRouter();
  const [search, setSearch] = useState('');
  const [pendingDeleteId, setPendingDeleteId] = useState<string | null>(null);

  const requestDelete = useCallback((id: string) => {
    setPendingDeleteId(id);
  }, []);

  const handleConfirmDelete = useCallback(() => {
    if (pendingDeleteId) {
      onDeleteConversation(pendingDeleteId);
      setPendingDeleteId(null);
    }
  }, [pendingDeleteId, onDeleteConversation]);

  const handleCancelDelete = useCallback(() => {
    setPendingDeleteId(null);
  }, []);

  const filtered = useMemo(() => {
    const q = search.trim().toLowerCase();
    if (!q) return conversations;
    return conversations.filter((c) => (c.title || '').toLowerCase().includes(q));
  }, [conversations, search]);

  const handleLogout = async () => {
    try {
      await logout();
    } finally {
      if (typeof window !== 'undefined') {
        sessionStorage.removeItem('agromind_name');
        localStorage.removeItem('agromind_token');
      }
      router.push('/login');
    }
  };

  return (
    <div
      style={{
        display: 'flex',
        flexDirection: 'column',
        height: '100%',
        width: '100%',
        overflow: 'hidden',
      }}
    >
      <div
        style={{
          display: 'flex',
          alignItems: 'center',
          justifyContent: collapsed ? 'center' : 'space-between',
          padding: collapsed ? '20px 0' : '20px 24px',
          minHeight: 72,
          flexShrink: 0,
        }}
      >
        {!collapsed && (
          <Image
            src="/logo.svg"
            alt="AgroMind"
            width={70}
            height={22}
            style={{ scale: '2.1', transformOrigin: 'left center' }}
          />
        )}
        <button
          onClick={onToggleCollapse}
          aria-label={collapsed ? 'Expand' : 'Collapse'}
          className="sidebar-collapse-btn sidebar-collapse-btn--desktop"
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            width: 28,
            height: 28,
            borderRadius: 8,
            background: 'rgba(255,255,255,0.08)',
            border: 'none',
            cursor: 'pointer',
            color: '#FFFFFF',
            flexShrink: 0,
          }}
        >
          {collapsed ? <ChevronRight size={14} /> : <ChevronLeft size={14} />}
        </button>
      </div>

      <div style={{ padding: collapsed ? '0 12px 12px' : '0 24px 12px', flexShrink: 0 }}>
        <button
          onClick={() => {
            onNewChat();
          }}
          aria-label="New Chat"
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            gap: 8,
            width: '100%',
            height: 42,
            background: theme.newChatGradient,
            border: 'none',
            borderRadius: 9999,
            cursor: 'pointer',
            color: '#FFFFFF',
          }}
        >
          <Plus size={14} strokeWidth={2.5} />
          {!collapsed && (
            <span style={{ fontFamily: "'Inter', sans-serif", fontWeight: 600, fontSize: 15 }}>
              New Chat
            </span>
          )}
        </button>
      </div>

      {!collapsed && (
        <div style={{ padding: '0 24px 8px', flexShrink: 0 }}>
          <button
            type="button"
            onClick={() => router.push('/chat')}
            style={{
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              gap: 8,
              width: '100%',
              height: 38,
              background: 'rgba(255,255,255,0.06)',
              border: `1px solid ${theme.bottomBorderColor}`,
              borderRadius: 9999,
              cursor: 'pointer',
              color: theme.historyTextColor,
              fontFamily: "'Inter', sans-serif",
              fontWeight: 600,
              fontSize: 13,
            }}
          >
            <LayoutGrid size={14} />
            All assistants
          </button>
        </div>
      )}

      {!collapsed && (
        <div style={{ padding: '0 24px 4px', flexShrink: 0 }}>
          <div style={{ position: 'relative' }}>
            <Search
              size={14}
              style={{
                position: 'absolute',
                left: 12,
                top: '50%',
                transform: 'translateY(-50%)',
                color: theme.searchIconColor,
                pointerEvents: 'none',
              }}
            />
            <input
              type="text"
              placeholder="Search conversations..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              style={{
                width: '100%',
                height: 40,
                background: theme.searchBg,
                border: 'none',
                borderRadius: 16,
                padding: '0 16px 0 38px',
                fontFamily: "'Inter', sans-serif",
                fontSize: 16,
                color: theme.searchTextColor,
                outline: 'none',
                boxSizing: 'border-box',
              }}
            />
          </div>
        </div>
      )}

      <div
        style={{
          flex: 1,
          padding: collapsed ? '24px 0 0' : '28px 24px 0',
          overflowY: 'auto',
          display: 'flex',
          flexDirection: 'column',
          gap: collapsed ? 0 : 12,
        }}
      >
        {!collapsed && (
          <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
            <Clock size={11} color={theme.historyIconColor} />
            <span
              style={{
                fontFamily: "'Inter', sans-serif",
                fontWeight: 600,
                fontSize: 11,
                letterSpacing: '0.6px',
                textTransform: 'uppercase',
                color: theme.historyTextColor,
              }}
            >
              Chat History
            </span>
          </div>
        )}
        {!collapsed ? (
          filtered.length === 0 ? (
            <div
              style={{
                display: 'flex',
                flexDirection: 'column',
                alignItems: 'center',
                justifyContent: 'center',
                padding: '24px 0',
                gap: 12,
              }}
            >
              <div
                style={{
                  width: 64,
                  height: 64,
                  borderRadius: 24,
                  background: theme.emptyIconBg,
                  display: 'flex',
                  alignItems: 'center',
                  justifyContent: 'center',
                  marginBottom: 4,
                }}
              >
                <MessageSquare size={24} color="#FFFFFF" />
              </div>
              <span
                style={{
                  fontFamily: "'Inter', sans-serif",
                  fontWeight: 600,
                  fontSize: 15,
                  color: theme.emptyTitleColor,
                  textAlign: 'center',
                }}
              >
                No conversations yet
              </span>
              <span
                style={{
                  fontFamily: "'Inter', sans-serif",
                  fontWeight: 400,
                  fontSize: 12,
                  lineHeight: '20px',
                  color: theme.emptyDescColor,
                  textAlign: 'center',
                  maxWidth: 200,
                }}
              >
                Send a message below — it will appear here.
              </span>
            </div>
          ) : (
            <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
              {filtered.map((c) => {
                const active = c.id === activeConversationId;
                return (
                  <div
                    key={c.id}
                    className="sidebar-convo-item"
                    style={{
                      display: 'flex',
                      alignItems: 'center',
                      width: '100%',
                      borderRadius: 12,
                      border: active
                        ? `1px solid ${theme.bottomBorderColor}`
                        : '1px solid transparent',
                      background: active ? 'rgba(255,255,255,0.08)' : 'transparent',
                      color: theme.historyTextColor,
                      minWidth: 0,
                    }}
                  >
                    <button
                      type="button"
                      onClick={() => onSelectConversation(c.id)}
                      style={{
                        textAlign: 'left',
                        flex: 1,
                        padding: '10px 12px',
                        background: 'transparent',
                        border: 'none',
                        cursor: 'pointer',
                        color: 'inherit',
                        minWidth: 0,
                      }}
                    >
                      <div
                        style={{
                          fontFamily: "'Inter', sans-serif",
                          fontWeight: 600,
                          fontSize: 13,
                          lineHeight: 1.3,
                          overflow: 'hidden',
                          textOverflow: 'ellipsis',
                          whiteSpace: 'nowrap',
                        }}
                      >
                        {c.title || 'Conversation'}
                      </div>
                      <div
                        style={{
                          fontFamily: "'Inter', sans-serif",
                          fontSize: 11,
                          opacity: 0.65,
                          marginTop: 2,
                        }}
                      >
                        {c.messageCount} messages
                      </div>
                    </button>
                    {!collapsed && (
                      <button
                        type="button"
                        onClick={(e) => {
                          e.stopPropagation();
                          requestDelete(c.id);
                        }}
                        style={{
                          background: 'transparent',
                          border: 'none',
                          cursor: 'pointer',
                          color: 'rgba(255,255,255,0.4)',
                          padding: '10px 12px',
                          display: 'flex',
                          alignItems: 'center',
                          justifyContent: 'center',
                        }}
                        className="delete-convo-btn"
                        title="Delete chat"
                      >
                        <Trash2 size={14} />
                      </button>
                    )}
                  </div>
                );
              })}
            </div>
          )
        ) : (
          <div style={{ display: 'flex', justifyContent: 'center', paddingTop: 8 }}>
            <MessageSquare size={20} color={theme.historyIconColor} opacity={0.5} />
          </div>
        )}
      </div>

      <div
        style={{
          borderTop: `1px solid ${theme.bottomBorderColor}`,
          padding: collapsed ? '16px 12px' : '20px 24px',
          display: 'flex',
          flexDirection: 'column',
          gap: 8,
          flexShrink: 0,
        }}
      >
        <button
          onClick={() => {
            router.push(`/models/${theme.id}`);
          }}
          title="AI Models"
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: collapsed ? 'center' : 'flex-start',
            gap: 12,
            width: '100%',
            height: 40,
            background: 'transparent',
            border: 'none',
            borderRadius: 8,
            cursor: 'pointer',
            color: '#FFFFFF',
            padding: collapsed ? 0 : '0 16px',
          }}
        >
          <Cpu size={14} />
          {!collapsed && (
            <span style={{ fontFamily: "'Inter', sans-serif", fontWeight: 500, fontSize: 14 }}>
              AI Models
            </span>
          )}
        </button>
        <button
          onClick={() => {
            document.body.style.background = '#03160A';
            router.push('/onboarding');
          }}
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: collapsed ? 'center' : 'flex-start',
            gap: 12,
            width: '100%',
            height: 40,
            background: 'transparent',
            border: 'none',
            borderRadius: 8,
            cursor: 'pointer',
            color: '#FFFFFF',
            padding: collapsed ? 0 : '0 16px',
          }}
        >
          <Home size={14} />
          {!collapsed && (
            <span style={{ fontFamily: "'Inter', sans-serif", fontWeight: 500, fontSize: 14 }}>
              Home
            </span>
          )}
        </button>
        <button
          onClick={handleLogout}
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: collapsed ? 'center' : 'flex-start',
            gap: 12,
            width: '100%',
            height: 42,
            background: 'transparent',
            border: `1px solid ${theme.logoutBorderColor}`,
            borderRadius: 8,
            cursor: 'pointer',
            color: '#FFFFFF',
            padding: collapsed ? 0 : '0 16px',
            boxSizing: 'border-box',
          }}
        >
          <LogOut size={14} />
          {!collapsed && (
            <span style={{ fontFamily: "'Inter', sans-serif", fontWeight: 500, fontSize: 14 }}>
              Logout
            </span>
          )}
        </button>
      </div>

      <DeleteConfirmDialog
        open={pendingDeleteId !== null}
        onConfirm={handleConfirmDelete}
        onCancel={handleCancelDelete}
      />
    </div>
  );
}

export default function ChatSidebar({
  theme,
  collapsed,
  onToggleCollapse,
  mobileOpen,
  onMobileClose,
  conversations,
  activeConversationId,
  onSelectConversation,
  onNewChat,
  onDeleteConversation,
}: Props) {
  return (
    <SidebarShell
      collapsed={collapsed}
      collapsedWidth={72}
      expandedWidth={320}
      bg={theme.sidebarBg}
      border="rgba(0,0,0,0.05)"
      className="chat-sidebar"
      mobileOpen={mobileOpen}
      onMobileClose={onMobileClose}
    >
      <ChatSidebarInner
        theme={theme}
        collapsed={collapsed}
        onToggleCollapse={onToggleCollapse}
        conversations={conversations}
        activeConversationId={activeConversationId}
        onSelectConversation={onSelectConversation}
        onNewChat={onNewChat}
        onDeleteConversation={onDeleteConversation}
      />
    </SidebarShell>
  );
}
