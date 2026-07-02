/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import '../../../../core/network/api_client.dart';
import '../models/llm_models.dart';

/// Core API LLM + conversations (`/api/llm/*`). Uses [ApiClient] cookie jar.
class LLMService {
  LLMService(this._api);
  final ApiClient _api;

  Future<List<ConversationResponse>> getConversations() async {
    final raw = await _api.get('/api/llm/conversations');
    final list = raw is List<dynamic> ? raw : (raw as Map<String, dynamic>)['items'] as List<dynamic>? ?? [];
    return list.map((e) => ConversationResponse.fromJson(Map<String, dynamic>.from(e as Map))).toList();
  }

  Future<ConversationHistoryResponse> getConversationWithHistory(String id) async {
    final raw = await _api.get('/api/llm/conversations/$id');
    final map = raw is Map<String, dynamic> ? raw : Map<String, dynamic>.from(raw as Map);
    return ConversationHistoryResponse.fromJson(map);
  }

  Future<ConversationResponse> createConversation({
    String? moduleContext,
    String? title,
  }) async {
    final response = await _api.post('/api/llm/conversations', {
      if (moduleContext != null) 'moduleContext': moduleContext,
      if (title != null) 'title': title,
    });
    final map = response is Map<String, dynamic> ? response : Map<String, dynamic>.from(response as Map);
    return ConversationResponse.fromJson(map);
  }

  Future<void> deleteConversation(String id) async {
    await _api.delete('/api/llm/conversations/$id');
  }

  Future<ChatResponse> sendMessage(SendMessageRequest request) async {
    final response = await _api.post('/api/llm/chat/message', request.toJson());
    final map = response is Map<String, dynamic> ? response : Map<String, dynamic>.from(response as Map);
    return ChatResponse.fromJson(map);
  }

  /// Same as [getConversationWithHistory] — alias for chat history endpoint.
  Future<ConversationHistoryResponse> getChatHistory(String conversationId) async {
    final raw = await _api.get('/api/llm/chat/history/$conversationId');
    final map = raw is Map<String, dynamic> ? raw : Map<String, dynamic>.from(raw as Map);
    return ConversationHistoryResponse.fromJson(map);
  }
}
