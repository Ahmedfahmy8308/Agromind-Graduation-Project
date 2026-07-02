// © 2025–2026 Agromind Team

using Agromind_Core_API.Modules.Auth.Entities;

namespace Agromind_Core_API.Modules.LLM.Entities;

public class Conversation
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public string UserId { get; set; } = string.Empty;
    public string ModuleContext { get; set; } = "general"; // agriculture, aquaculture, weather, energy, general
    public string Title { get; set; } = "New Conversation";
    public int MessageCount { get; set; } = 0;
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;

    public AppUser? User { get; set; }
    public ICollection<ChatMessage> Messages { get; set; } = [];
}
