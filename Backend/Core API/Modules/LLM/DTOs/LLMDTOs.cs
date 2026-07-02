// © 2025–2026 Agromind Team

namespace Agromind_Core_API.Modules.LLM.DTOs;

public record CreateConversationDto(
    string? ModuleContext,
    string? Title
);

public record ConversationResponseDto(
    Guid Id,
    string ModuleContext,
    string Title,
    int MessageCount,
    DateTime CreatedAt,
    DateTime UpdatedAt
);

public record SendMessageDto(
    Guid ConversationId,
    string UserMessage,
    string? ModuleContext,
    string MessageType = "text",
    List<ChatMessagePartDto>? Parts = null,
    List<string>? AttachmentUrls = null,
    bool IncludeRag = true
);

public record ChatResponseDto(
    Guid ConversationId,
    string UserMessage,
    string MessageType,
    string BotResponse,
    string? BotPayloadJson,
    List<string>? Sources,
    double? Confidence,
    List<string>? AttachmentUrls,
    DateTime Timestamp
);

public record ConversationHistoryDto(
    Guid ConversationId,
    string ModuleContext,
    string Title,
    List<MessageDto> Messages
);

public record MessageDto(
    int Id,
    string MessageType,
    string UserMessage,
    string? UserPayloadJson,
    string BotResponse,
    string? BotPayloadJson,
    List<string>? Sources,
    double? Confidence,
    List<string>? AttachmentUrls,
    DateTime Timestamp
);

public record ChatMessagePartDto(
    string Type,
    string? Text = null,
    string? Url = null,
    string? Caption = null
);

public class SendMessageFormDto
{
    public Guid ConversationId { get; set; }
    public string UserMessage { get; set; } = string.Empty;
    public string? ModuleContext { get; set; }
    public string MessageType { get; set; } = "text";
    public bool IncludeRag { get; set; } = true;
    public List<IFormFile>? Attachments { get; set; }
}
