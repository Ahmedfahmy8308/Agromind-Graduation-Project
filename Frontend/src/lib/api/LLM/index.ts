/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── LLM / Chat API Client ──────────────────────────────────────────────────────

import apiClient from '../client';
import type {
  CreateConversationRequest,
  SendMessageRequest,
  ConversationResponse,
  ConversationHistory,
  ChatResponse,
} from '@/lib/types/LLM';

// ── Conversations ──────────────────────────────────────────────────────────────

/**
 * List all conversations for the current user.
 */
export async function getConversations(): Promise<ConversationResponse[]> {
  const { data } = await apiClient.get<ConversationResponse[]>('/api/llm/conversations');
  return data;
}

/**
 * Get a single conversation with its full message history.
 */
export async function getConversation(id: string): Promise<ConversationHistory> {
  const { data } = await apiClient.get<ConversationHistory>(`/api/llm/conversations/${id}`);
  return data;
}

/**
 * Start a new conversation.
 * Optionally pass a moduleContext (e.g. 'agriculture', 'aquaculture') and a title.
 */
export async function createConversation(
  request: CreateConversationRequest = {},
): Promise<ConversationResponse> {
  const { data } = await apiClient.post<ConversationResponse>('/api/llm/conversations', request);
  return data;
}

/**
 * Delete a conversation and all its messages.
 */
export async function deleteConversation(id: string): Promise<void> {
  await apiClient.delete(`/api/llm/conversations/${id}`);
}

// ── Chat ───────────────────────────────────────────────────────────────────────

/**
 * Send a plain-text (or structured) message and receive an AI response.
 * The conversation must be created first via createConversation().
 */
export async function sendMessage(request: SendMessageRequest): Promise<ChatResponse> {
  const { data } = await apiClient.post<ChatResponse>('/api/llm/chat/message', request);
  return data;
}

/**
 * Send a multimodal message with file attachments.
 * Files are uploaded together with the message in a single multipart request.
 */
export async function sendMessageWithFiles(
  conversationId: string,
  userMessage: string,
  files: File[],
  options?: {
    moduleContext?: string;
    messageType?: string;
    includeRag?: boolean;
  },
): Promise<ChatResponse> {
  const form = new FormData();
  form.append('conversationId', conversationId);
  form.append('userMessage', userMessage);
  if (options?.moduleContext) form.append('moduleContext', options.moduleContext);
  form.append('messageType', options?.messageType ?? 'text');
  form.append('includeRag', String(options?.includeRag ?? true));
  files.forEach((file) => form.append('attachments', file));

  const { data } = await apiClient.post<ChatResponse>('/api/llm/chat/message/upload', form);
  return data;
}

/**
 * Get the full message history for a conversation.
 * (Alias for getConversation — returns same shape.)
 */
export async function getChatHistory(conversationId: string): Promise<ConversationHistory> {
  const { data } = await apiClient.get<ConversationHistory>(
    `/api/llm/chat/history/${conversationId}`,
  );
  return data;
}
