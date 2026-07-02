// © 2025–2026 Agromind Team

using Agromind_Core_API.Modules.LLM.DTOs;

namespace Agromind_Core_API.Modules.LLM.Services.Interfaces;

public interface IConversationService
{
    Task<IEnumerable<ConversationResponseDto>> GetConversationsAsync(string userId);
    Task<ConversationHistoryDto?> GetConversationWithHistoryAsync(Guid conversationId, string userId);
    Task<ConversationResponseDto> CreateConversationAsync(string userId, CreateConversationDto dto);
    Task<bool> DeleteConversationAsync(Guid conversationId, string userId);
}

public interface ILLMService
{
    Task<ChatResponseDto> SendMessageAsync(string userId, SendMessageDto dto);
}
