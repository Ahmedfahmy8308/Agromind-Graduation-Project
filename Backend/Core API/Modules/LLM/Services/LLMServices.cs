// © 2025–2026 Agromind Team

using System.Collections.Generic;
using System.Text;
using System.Text.Json;
using Agromind_Core_API.Common.Extensions;
using Agromind_Core_API.Data;
using Agromind_Core_API.Modules.LLM.DTOs;
using Agromind_Core_API.Modules.LLM.Entities;
using Agromind_Core_API.Modules.LLM.Services.Interfaces;
using Microsoft.EntityFrameworkCore;
using Microsoft.AspNetCore.Http;

namespace Agromind_Core_API.Modules.LLM.Services;

public class ConversationService : IConversationService
{
    private readonly AppDbContext _db;
    private readonly ILogger<ConversationService> _logger;

    public ConversationService(AppDbContext db, ILogger<ConversationService> logger)
    {
        _db = db; _logger = logger;
    }

    public async Task<IEnumerable<ConversationResponseDto>> GetConversationsAsync(string userId)
        => await _db.Conversations
            .Where(c => c.UserId == userId)
            .OrderByDescending(c => c.UpdatedAt)
            .Select(c => new ConversationResponseDto(c.Id, c.ModuleContext, c.Title, c.MessageCount, c.CreatedAt, c.UpdatedAt))
            .ToListAsync();

    public async Task<ConversationHistoryDto?> GetConversationWithHistoryAsync(Guid conversationId, string userId)
    {
        var conv = await _db.Conversations
            .Include(c => c.Messages)
            .FirstOrDefaultAsync(c => c.Id == conversationId && c.UserId == userId);

        if (conv is null) return null;

        var messages = conv.Messages.OrderBy(m => m.Timestamp).Select(m => new MessageDto(
            m.Id,
            m.MessageType,
            m.UserMessage,
            m.UserPayloadJson,
            m.BotResponse,
            m.BotPayloadJson,
            m.SourcesJson is null ? null : JsonSerializer.Deserialize<List<string>>(m.SourcesJson),
            m.Confidence,
            m.AttachmentUrlsJson is null ? null : JsonSerializer.Deserialize<List<string>>(m.AttachmentUrlsJson),
            m.Timestamp
        )).ToList();

        return new ConversationHistoryDto(conv.Id, conv.ModuleContext, conv.Title, messages);
    }

    public async Task<ConversationResponseDto> CreateConversationAsync(string userId, CreateConversationDto dto)
    {
        var conv = new Conversation
        {
            UserId = userId,
            ModuleContext = dto.ModuleContext ?? "general",
            Title = dto.Title ?? "New Conversation",
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow
        };
        _db.Conversations.Add(conv);
        await _db.SaveChangesAsync();
        _logger.LogInformation("Conversation created: {Id} for user {UserId}", conv.Id, userId);
        return new ConversationResponseDto(conv.Id, conv.ModuleContext, conv.Title, conv.MessageCount, conv.CreatedAt, conv.UpdatedAt);
    }

    public async Task<bool> DeleteConversationAsync(Guid conversationId, string userId)
    {
        var conv = await _db.Conversations.FirstOrDefaultAsync(c => c.Id == conversationId && c.UserId == userId);
        if (conv is null) return false;
        _db.Conversations.Remove(conv);
        await _db.SaveChangesAsync();
        return true;
    }
}

public class LLMService : ILLMService
{
    private readonly HttpClient _http;
    private readonly AppDbContext _db;
    private readonly ILogger<LLMService> _logger;
    private readonly IWebHostEnvironment _env;
    private readonly IHttpContextAccessor _httpContextAccessor;

    /// <summary>Preserve dictionary keys as snake_case for the Python LLM API (Pydantic).</summary>
    private static readonly JsonSerializerOptions LlmOutboundJson = new()
    {
        PropertyNamingPolicy = null,
    };

    public LLMService(IHttpClientFactory factory, AppDbContext db,
        ILogger<LLMService> logger, IWebHostEnvironment env, IHttpContextAccessor httpContextAccessor)
    {
        _http = factory.CreateLlmApiClient();
        _db = db;
        _logger = logger;
        _env = env;
        _httpContextAccessor = httpContextAccessor;
    }

    public async Task<ChatResponseDto> SendMessageAsync(string userId, SendMessageDto dto)
    {
        var conversation = await _db.Conversations
            .Include(c => c.Messages)
            .FirstOrDefaultAsync(c => c.Id == dto.ConversationId && c.UserId == userId)
            ?? throw new KeyNotFoundException($"Conversation {dto.ConversationId} not found");

        string botResponse;
        var endpoint = "/api/chat/";
        var messageType = string.IsNullOrWhiteSpace(dto.MessageType) ? "text" : dto.MessageType.Trim().ToLowerInvariant();
        var attachmentUrls = dto.AttachmentUrls?.Where(url => !string.IsNullOrWhiteSpace(url)).ToList();
        var parts = dto.Parts ?? [];

        // ── Call LLM API (or mock in development if unavailable) ──────────────
        try
        {
            var user = _httpContextAccessor.HttpContext?.User;
            var userName = user?.FindFirst("full_name")?.Value ?? user?.FindFirst(System.Security.Claims.ClaimTypes.Name)?.Value;

            var messageRows = new List<Dictionary<string, object?>>();
            foreach (var m in conversation.Messages.OrderBy(m => m.Timestamp))
            {
                messageRows.Add(new Dictionary<string, object?> { ["role"] = "user", ["content"] = m.UserMessage });
                messageRows.Add(new Dictionary<string, object?> { ["role"] = "assistant", ["content"] = m.BotResponse });
            }

            messageRows.Add(new Dictionary<string, object?> { ["role"] = "user", ["content"] = dto.UserMessage });

            var ctx = (dto.ModuleContext ?? conversation.ModuleContext ?? "general").Trim().ToLowerInvariant();

            var payload = new Dictionary<string, object?>
            {
                ["messages"] = messageRows,
                ["max_new_tokens"] = 256,
                ["temperature"] = 0.35,
                ["top_p"] = 0.9,
                ["response_mode"] = "balanced",
                ["user_name"] = userName,
                ["source_module"] = ctx,
                ["chat_session"] = ctx is "general" or "agriculture" or "aquaculture" or "weather" or "energy" ? ctx : "general"
            };

            var json = JsonSerializer.Serialize(payload, LlmOutboundJson);
            using var httpContent = new StringContent(json, Encoding.UTF8, "application/json");
            var response = await _http.PostAsync(endpoint, httpContent);
            response.EnsureSuccessStatusCode();

            var root = JsonDocument.Parse(await response.Content.ReadAsStringAsync()).RootElement;
            botResponse = root.GetProperty("response").GetString() ?? "No response";
        }
        catch (Exception ex) when (_env.IsDevelopment())
        {
            _logger.LogWarning("LLM API unavailable (dev mode — using stub): {Message}", ex.Message);
            botResponse = $"[Dev Stub] I received your {messageType} message about '{dto.UserMessage}'. " +
                          "The LLM API is not yet running. Start it on port 5010 to get real responses.";
        }

        // ── Store in DB ────────────────────────────────────────────────────────
        var message = new ChatMessage
        {
            ConversationId = dto.ConversationId,
            MessageType = messageType,
            UserMessage = dto.UserMessage,
            UserPayloadJson = parts.Count > 0 || attachmentUrls is not null
                ? JsonSerializer.Serialize(new { parts, attachments = attachmentUrls, includeRag = dto.IncludeRag })
                : null,
            BotResponse = botResponse,
            BotPayloadJson = JsonSerializer.Serialize(new { response = botResponse, messageType }),
            AttachmentUrlsJson = attachmentUrls is null ? null : JsonSerializer.Serialize(attachmentUrls),
            SourcesJson = null,
            Confidence = null,
            Timestamp = DateTime.UtcNow
        };
        _db.ChatMessages.Add(message);

        conversation.MessageCount++;
        conversation.UpdatedAt = DateTime.UtcNow;
        if (conversation.MessageCount == 1)
            conversation.Title = dto.UserMessage.Length > 60
                ? dto.UserMessage[..60] + "..."
                : dto.UserMessage;

        await _db.SaveChangesAsync();

        return new ChatResponseDto(
            dto.ConversationId,
            dto.UserMessage,
            messageType,
            botResponse,
            JsonSerializer.Serialize(new { response = botResponse, messageType }),
            null,
            null,
            attachmentUrls,
            message.Timestamp
        );
    }
}
