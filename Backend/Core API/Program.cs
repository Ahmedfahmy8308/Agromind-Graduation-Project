/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using Agromind_Core_API.Common.Extensions;
using Agromind_Core_API.Common.Middleware;
using Agromind_Core_API.Common.Seeders;
using Agromind_Core_API.Common.Services;
using Agromind_Core_API.Modules.Agriculture;
using Agromind_Core_API.Modules.Aquaculture;
using Agromind_Core_API.Modules.Auth;
using Agromind_Core_API.Modules.Energy;
using Agromind_Core_API.Modules.LLM;
using Agromind_Core_API.Modules.Users;
using Agromind_Core_API.Modules.Weather;
using Microsoft.AspNetCore.Server.Kestrel.Core;
using Serilog;

var builder = WebApplication.CreateBuilder(args);

// ── Serilog ───────────────────────────────────────────────────────────────────
builder.Host.UseSerilog((context, config) =>
    config.ReadFrom.Configuration(context.Configuration));

// ── Database ──────────────────────────────────────────────────────────────────
builder.Services.AddDatabase(builder.Configuration);

// ── Controllers & JSON settings ───────────────────────────────────────────────
builder.Services.AddControllers()
    .AddJsonOptions(options =>
    {
        // Serialize enums as strings (e.g., "User" instead of 0)
        options.JsonSerializerOptions.Converters.Add(
            new System.Text.Json.Serialization.JsonStringEnumConverter());
        options.JsonSerializerOptions.PropertyNamingPolicy =
            System.Text.Json.JsonNamingPolicy.CamelCase;
    });

// ── Swagger / OpenAPI ─────────────────────────────────────────────────────────
builder.Services.AddSwaggerServices();

// ── CORS ──────────────────────────────────────────────────────────────────────
builder.Services.AddCorsPolicy(builder.Configuration, builder.Environment);

// ── External API Clients (AI API + LLM API) ───────────────────────────────────
builder.Services.AddExternalApiClients(builder.Configuration);

// ── Authorization Policies ────────────────────────────────────────────────────
builder.Services.AddAuthorizationPolicies();

// ── Kestrel — request body size limit (100 MB for image uploads) ──────────────
builder.Services.Configure<KestrelServerOptions>(options =>
    options.Limits.MaxRequestBodySize = 100 * 1024 * 1024);

// ── Feature Modules ───────────────────────────────────────────────────────────
builder.Services.AddAuthModule(builder.Configuration);
builder.Services.AddUsersModule();
builder.Services.AddAquacultureModule();
builder.Services.AddAgricultureModule();
builder.Services.AddWeatherModule();
builder.Services.AddEnergyModule();
builder.Services.AddLLMModule();

// ── Shared Infrastructure Services ────────────────────────────────────────────
builder.Services.AddHttpContextAccessor();
builder.Services.AddScoped<IFileUploadService, FileUploadService>();
builder.Services.AddScoped<ILLMEnhancementService, LLMEnhancementService>();
builder.Services.AddHealthChecks();

// ── Host URLs
builder.WebHost.UseUrls("http://*:5000");

// ═════════════════════════════════════════════════════════════════════════════
var app = builder.Build();
// ═════════════════════════════════════════════════════════════════════════════

// ── Database migrations + seed data ──────────────────────────────────────────
await app.ApplyMigrationsAsync();
await AdminSeeder.SeedAsync(app.Services);

// Log Swagger and App URLs
var logger = app.Services.GetRequiredService<ILogger<Program>>();
logger.LogInformation("Application is running at: http://localhost:5000");
logger.LogInformation("Swagger UI is available at: http://localhost:5000/swagger");

// ── Middleware Pipeline ───────────────────────────────────────────────────────

// Global exception handler must be first
app.UseMiddleware<ExceptionHandlingMiddleware>();

// Swagger UI (all environments — restrict in production via reverse proxy if needed)
app.UseSwaggerUI();

// Serve static files (uploaded images from wwwroot/uploads/)
app.UseStaticFiles();

// CORS (before auth)
app.UseCorsPolicy();

// Auth
app.UseAuthentication();
app.UseAuthorization();

// Health check endpoint (for Docker, load balancers, etc.)
app.MapGet("/health", () => Results.Ok(new
{
    status = "healthy",
    service = "Agromind Core API",
    version = "v1",
    timestamp = DateTime.UtcNow
})).WithTags("Health").AllowAnonymous();

// Controllers
app.MapControllers();

app.Run();

// Expose Program for integration tests
public partial class Program { }
