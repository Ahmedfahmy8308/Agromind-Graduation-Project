// © 2025–2026 Agromind Team

using Agromind_Core_API.Modules.LLM.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;

namespace Agromind_Core_API.Modules.LLM.DataAccess.Configuration;

public class ConversationConfiguration : IEntityTypeConfiguration<Conversation>
{
    public void Configure(EntityTypeBuilder<Conversation> builder)
    {
        builder.ToTable("Conversations", "llm");
        builder.HasKey(c => c.Id);

        builder.Property(c => c.ModuleContext).IsRequired().HasMaxLength(50).HasDefaultValue("general");
        builder.Property(c => c.Title).IsRequired().HasMaxLength(200).HasDefaultValue("New Conversation");
        builder.Property(c => c.MessageCount).HasDefaultValue(0);

        builder.HasOne(c => c.User)
            .WithMany()
            .HasForeignKey(c => c.UserId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasIndex(c => c.UserId);
        builder.HasIndex(c => c.UpdatedAt);
        builder.HasIndex(c => new { c.UserId, c.ModuleContext });
    }
}

public class ChatMessageConfiguration : IEntityTypeConfiguration<ChatMessage>
{
    public void Configure(EntityTypeBuilder<ChatMessage> builder)
    {
        builder.ToTable("ChatMessages", "llm");
        builder.HasKey(m => m.Id);

        builder.Property(m => m.MessageType).IsRequired().HasMaxLength(20).HasDefaultValue("text");
        builder.Property(m => m.UserMessage).IsRequired();
        builder.Property(m => m.UserPayloadJson).HasColumnType("jsonb");
        builder.Property(m => m.BotResponse).IsRequired();
        builder.Property(m => m.BotPayloadJson).HasColumnType("jsonb");
        builder.Property(m => m.AttachmentUrlsJson).HasColumnType("jsonb");
        builder.Property(m => m.SourcesJson).HasColumnType("jsonb");

        builder.HasOne(m => m.Conversation)
            .WithMany(c => c.Messages)
            .HasForeignKey(m => m.ConversationId)
            .OnDelete(DeleteBehavior.Cascade);

        builder.HasIndex(m => m.ConversationId);
        builder.HasIndex(m => m.Timestamp);
    }
}
