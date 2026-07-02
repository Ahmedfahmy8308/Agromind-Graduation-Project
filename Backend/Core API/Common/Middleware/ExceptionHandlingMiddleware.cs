/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using System.Net;
using System.Text.Json;

namespace Agromind_Core_API.Common.Middleware;

/// <summary>
/// Global exception handler middleware that returns consistent JSON error responses.
/// Handles common exception types with appropriate HTTP status codes.
/// </summary>
public class ExceptionHandlingMiddleware
{
    private readonly RequestDelegate _next;
    private readonly ILogger<ExceptionHandlingMiddleware> _logger;
    private readonly IWebHostEnvironment _env;

    public ExceptionHandlingMiddleware(
        RequestDelegate next,
        ILogger<ExceptionHandlingMiddleware> logger,
        IWebHostEnvironment env)
    {
        _next = next;
        _logger = logger;
        _env = env;
    }

    public async Task InvokeAsync(HttpContext context)
    {
        try
        {
            await _next(context);
        }
        catch (Exception ex)
        {
            await HandleExceptionAsync(context, ex);
        }
    }

    private async Task HandleExceptionAsync(HttpContext context, Exception exception)
    {
        var (statusCode, message) = exception switch
        {
            ArgumentNullException e => (HttpStatusCode.BadRequest, $"Required value missing: {e.ParamName}"),
            ArgumentException e => (HttpStatusCode.BadRequest, e.Message),
            UnauthorizedAccessException => (HttpStatusCode.Unauthorized, "Authentication required"),
            InvalidOperationException e => (HttpStatusCode.BadRequest, e.Message),
            KeyNotFoundException => (HttpStatusCode.NotFound, "The requested resource was not found"),
            NotSupportedException e => (HttpStatusCode.BadRequest, e.Message),
            HttpRequestException e => (HttpStatusCode.BadGateway, $"External service error: {e.Message}"),
            TimeoutException => (HttpStatusCode.GatewayTimeout, "External service request timed out — please try again"),
            TaskCanceledException => (HttpStatusCode.GatewayTimeout, "External service request was cancelled — please try again"),
            _ => (HttpStatusCode.InternalServerError, "An unexpected error occurred. Please try again later.")
        };

        _logger.LogError(exception,
            "Unhandled {ExceptionType} → {StatusCode}: {Message} | Path: {Path} | Method: {Method}",
            exception.GetType().Name,
            (int)statusCode,
            exception.Message,
            context.Request.Path,
            context.Request.Method);

        if (context.Response.HasStarted)
            return;

        context.Response.ContentType = "application/json";
        context.Response.StatusCode = (int)statusCode;

        var response = new
        {
            success = false,
            statusCode = (int)statusCode,
            message,
            // Include stack trace only in development (never in production)
            detail = _env.IsDevelopment() ? exception.ToString() : null,
            timestamp = DateTime.UtcNow
        };

        var options = new JsonSerializerOptions
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
            DefaultIgnoreCondition = System.Text.Json.Serialization.JsonIgnoreCondition.WhenWritingNull
        };

        await context.Response.WriteAsync(JsonSerializer.Serialize(response, options));
    }
}
