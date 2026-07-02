// © 2025–2026 Agromind Team

using System.Security.Claims;
using Agromind_Core_API.Common.Helpers;
using Agromind_Core_API.Common.Services;
using Agromind_Core_API.Modules.LLM.DTOs;
using Agromind_Core_API.Modules.LLM.Services.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Agromind_Core_API.Modules.LLM.Controllers;

[ApiController]
[Route("api/llm")]
[Authorize]
[Produces("application/json")]
public class LLMController : ControllerBase
{
    private readonly IConversationService _conversationService;
    private readonly ILLMService _llmService;
    private readonly IFileUploadService _fileUploadService;
    private readonly ILogger<LLMController> _logger;

    public LLMController(IConversationService conversationService, ILLMService llmService, IFileUploadService fileUploadService, ILogger<LLMController> logger)
    {
        _conversationService = conversationService;
        _llmService = llmService;
        _fileUploadService = fileUploadService;
        _logger = logger;
    }

    private string UserId => User.FindFirstValue(ClaimTypes.NameIdentifier)!;

    // ── Conversations ─────────────────────────────────────────────────────────

    /// <summary>List all conversations for the current user</summary>
    [HttpGet("conversations")]
    public async Task<IActionResult> GetConversations()
    {
        var conversations = await _conversationService.GetConversationsAsync(UserId);
        return Ok(ApiResponse<IEnumerable<ConversationResponseDto>>.Ok(conversations, "Conversations retrieved"));
    }

    /// <summary>Get a conversation with full message history</summary>
    [HttpGet("conversations/{id:guid}")]
    public async Task<IActionResult> GetConversation(Guid id)
    {
        var conversation = await _conversationService.GetConversationWithHistoryAsync(id, UserId);
        if (conversation is null) return NotFound(ApiResponse<object>.Fail("Conversation not found"));
        return Ok(ApiResponse<ConversationHistoryDto>.Ok(conversation));
    }

    /// <summary>Start a new conversation</summary>
    [HttpPost("conversations")]
    public async Task<IActionResult> CreateConversation([FromBody] CreateConversationDto dto)
    {
        var conversation = await _conversationService.CreateConversationAsync(UserId, dto);
        return CreatedAtAction(nameof(GetConversation), new { id = conversation.Id },
            ApiResponse<ConversationResponseDto>.Ok(conversation, "Conversation started"));
    }

    /// <summary>Delete a conversation and all its messages</summary>
    [HttpDelete("conversations/{id:guid}")]
    public async Task<IActionResult> DeleteConversation(Guid id)
    {
        var deleted = await _conversationService.DeleteConversationAsync(id, UserId);
        if (!deleted) return NotFound(ApiResponse<object>.Fail("Conversation not found"));
        return Ok(ApiResponse<object>.Ok(new { }, "Conversation deleted"));
    }

    // ── Chat ──────────────────────────────────────────────────────────────────

    /// <summary>
    /// Send a message and receive an AI response.
    /// The conversation must exist before sending messages.
    /// In development, returns a stub response if LLM API is unavailable.
    /// </summary>
    [HttpPost("chat/message")]
    public async Task<IActionResult> SendMessage([FromBody] SendMessageDto dto)
    {
        try
        {
            var response = await _llmService.SendMessageAsync(UserId, dto);
            return Ok(ApiResponse<ChatResponseDto>.Ok(response, "Message processed"));
        }
        catch (KeyNotFoundException ex)
        {
            return NotFound(ApiResponse<object>.Fail(ex.Message));
        }
        catch (HttpRequestException ex)
        {
            _logger.LogError(ex, "LLM API error in SendMessage");
            return StatusCode(502, ApiResponse<object>.Fail(
                "LLM service unavailable. Ensure LLM API is running on port 5010."));
        }
    }

    /// <summary>
    /// Send a multimodal message with uploaded attachments.
    /// The files are stored under wwwroot/uploads/llm/{module}/{messageType}/ and the relative paths are stored in the message.
    /// </summary>
    [HttpPost("chat/message/upload")]
    [Consumes("multipart/form-data")]
    public async Task<IActionResult> SendMessageWithFiles([FromForm] SendMessageFormDto dto)
    {
        try
        {
            var attachmentUrls = new List<string>();
            var module = string.IsNullOrWhiteSpace(dto.ModuleContext) ? "general" : dto.ModuleContext.Trim().ToLowerInvariant();
            var messageType = string.IsNullOrWhiteSpace(dto.MessageType) ? "mixed" : dto.MessageType.Trim().ToLowerInvariant();

            if (dto.Attachments is not null)
            {
                foreach (var attachment in dto.Attachments)
                {
                    var uploaded = await _fileUploadService.SaveImageAsync(attachment, "llm", $"{module}/{messageType}");
                    attachmentUrls.Add(uploaded);
                }
            }

            var response = await _llmService.SendMessageAsync(UserId, new SendMessageDto(
                dto.ConversationId,
                dto.UserMessage,
                dto.ModuleContext,
                messageType,
                null,
                attachmentUrls,
                dto.IncludeRag
            ));

            return Ok(ApiResponse<ChatResponseDto>.Ok(response, "Message processed"));
        }
        catch (KeyNotFoundException ex)
        {
            return NotFound(ApiResponse<object>.Fail(ex.Message));
        }
        catch (ArgumentException ex)
        {
            return BadRequest(ApiResponse<object>.Fail(ex.Message));
        }
        catch (HttpRequestException ex)
        {
            _logger.LogError(ex, "LLM API error in SendMessageWithFiles");
            return StatusCode(502, ApiResponse<object>.Fail("LLM service unavailable. Ensure LLM API is running on port 5010."));
        }
    }

    /// <summary>Get message history for a conversation</summary>
    [HttpGet("chat/history/{conversationId:guid}")]
    public async Task<IActionResult> GetHistory(Guid conversationId)
    {
        var history = await _conversationService.GetConversationWithHistoryAsync(conversationId, UserId);
        if (history is null) return NotFound(ApiResponse<object>.Fail("Conversation not found"));
        return Ok(ApiResponse<ConversationHistoryDto>.Ok(history, "History retrieved"));
    }
}
