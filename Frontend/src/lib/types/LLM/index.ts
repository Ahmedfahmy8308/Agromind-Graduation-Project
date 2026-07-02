/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── LLM / Chat Module — Types ──────────────────────────────────────────────────

// ── Requests ──────────────────────────────────────────────────────────────────

export interface CreateConversationRequest {
  moduleContext?: string | null;
  title?: string | null;
}

export interface ChatMessagePart {
  type: string;
  text?: string | null;
  url?: string | null;
  caption?: string | null;
}

export interface SendMessageRequest {
  conversationId: string;
  userMessage: string;
  moduleContext?: string | null;
  messageType?: string;
  parts?: ChatMessagePart[] | null;
  attachmentUrls?: string[] | null;
  includeRag?: boolean;
}

// ── Responses ─────────────────────────────────────────────────────────────────

export interface ConversationResponse {
  id: string;
  moduleContext: string;
  title: string;
  messageCount: number;
  createdAt: string;
  updatedAt: string;
}

export interface ChatResponse {
  conversationId: string;
  userMessage: string;
  messageType: string;
  botResponse: string;
  botPayloadJson: string | null;
  sources: string[] | null;
  confidence: number | null;
  attachmentUrls: string[] | null;
  timestamp: string;
}

export interface MessageDto {
  id: number;
  messageType: string;
  userMessage: string;
  userPayloadJson: string | null;
  botResponse: string;
  botPayloadJson: string | null;
  sources: string[] | null;
  confidence: number | null;
  attachmentUrls: string[] | null;
  timestamp: string;
}

export interface ConversationHistory {
  conversationId: string;
  moduleContext: string;
  title: string;
  messages: MessageDto[];
}
