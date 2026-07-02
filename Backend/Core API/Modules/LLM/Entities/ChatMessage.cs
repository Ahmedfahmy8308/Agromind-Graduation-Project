// © 2025–2026 Agromind Team

namespace Agromind_Core_API.Modules.LLM.Entities;

public class ChatMessage
{
    public int Id { get; set; }
    public Guid ConversationId { get; set; }
    public string MessageType { get; set; } = "text";
    public string UserMessage { get; set; } = string.Empty;
    public string? UserPayloadJson { get; set; }
    public string BotResponse { get; set; } = string.Empty;
    public string? BotPayloadJson { get; set; }
    public string? AttachmentUrlsJson { get; set; }
    public string? SourcesJson { get; set; }  // JSON array of document sources
    public double? Confidence { get; set; }
    public DateTime Timestamp { get; set; } = DateTime.UtcNow;

    public Conversation? Conversation { get; set; }
}
