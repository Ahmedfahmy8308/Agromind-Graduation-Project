

// Swashbuckle.AspNetCore 10 uses Microsoft.OpenApi v2 which reorganised types.
// OpenApiInfo, OpenApiSecurityScheme etc. are in Microsoft.OpenApi (root namespace).
// Security requirement uses OpenApiSecuritySchemeReference instead of OpenApiSecurityScheme + Reference.
// OpenApiSchema.Type is now JsonSchemaType enum, not string.
using Microsoft.OpenApi;

namespace Agromind_Core_API.Common.Extensions;

/// <summary>
/// Swagger/OpenAPI configuration with JWT Bearer support and IFormFile upload handling.
/// Compatible with Swashbuckle.AspNetCore 10 + Microsoft.OpenApi v2.
/// </summary>
public static class SwaggerExtensions
{
    public static IServiceCollection AddSwaggerServices(this IServiceCollection services)
    {
        services.AddEndpointsApiExplorer();
        services.AddSwaggerGen(options =>
        {
            options.SwaggerDoc("v1", new OpenApiInfo
            {
                Title = "🌾 Agromind Core API",
                Version = "v1",
                Description = "Smart Aquaculture & Agriculture System — Central orchestrator API.",
                Contact = new OpenApiContact { Name = "Agromind Team", Email = "agromind@sci.kfs.edu.eg" }
            });

            // JWT Bearer authentication (Swashbuckle 10 style)
            options.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
            {
                Name = "Authorization",
                Type = SecuritySchemeType.Http,
                Scheme = "bearer",
                BearerFormat = "JWT",
                In = ParameterLocation.Header,
                Description = "Enter your JWT access token (the Bearer prefix is added automatically)."
            });

            // Use OpenApiSecuritySchemeReference (Swashbuckle 10 / OpenAPI v2)
            options.AddSecurityRequirement(_ => new OpenApiSecurityRequirement
            {
                {
                    new OpenApiSecuritySchemeReference("Bearer"),
                    new List<string>()
                }
            });

            // Support IFormFile multipart uploads — JsonSchemaType for v2
            options.MapType<IFormFile>(() => new OpenApiSchema
            {
                Type = JsonSchemaType.String,
                Format = "binary"
            });

            // Custom schema IDs to prevent conflicts from same-named DTOs across modules
            options.CustomSchemaIds(type => type.FullName?.Replace("+", ".") ?? type.Name);
        });

        return services;
    }

    public static WebApplication UseSwaggerUI(this WebApplication app)
    {
        app.UseSwagger(c =>
        {
            c.PreSerializeFilters.Add((swaggerDoc, httpReq) =>
            {
                var host = httpReq.Host.Host;
                var prefix = httpReq.Headers["X-Forwarded-Prefix"].ToString();
                if (string.IsNullOrEmpty(prefix))
                {
                    if (host == "localhost" || host == "127.0.0.1")
                    {
                        prefix = "/";
                    }
                    else
                    {
                        prefix = "/backend/core";
                    }
                }
                
                swaggerDoc.Servers = new List<OpenApiServer>
                {
                    new OpenApiServer { Url = prefix }
                };
            });
        });

        app.UseSwaggerUI(options =>
        {
            options.SwaggerEndpoint("v1/swagger.json", "Agromind Core API v1");
            options.RoutePrefix = "swagger";
            options.DocumentTitle = "Agromind Core API";
            options.DisplayRequestDuration();
            options.EnableTryItOutByDefault();
        });

        return app;
    }
}
