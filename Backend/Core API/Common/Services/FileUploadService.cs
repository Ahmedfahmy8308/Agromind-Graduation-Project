// © 2025–2026 Agromind Team

namespace Agromind_Core_API.Common.Services;

/// <summary>
/// Shared file upload service — validates MIME type, saves to wwwroot/uploads/{module}/,
/// and returns the relative URL. Used by Agriculture and Aquaculture image endpoints.
/// </summary>
public interface IFileUploadService
{
    /// <summary>
    /// Validates and saves an uploaded image.
    /// Returns the relative URL (e.g. /uploads/agriculture/crop-disease/abc123.jpg)
    /// </summary>
    Task<string> SaveImageAsync(IFormFile file, string module, string category);

    /// <summary>Deletes a previously saved upload file by relative URL.</summary>
    void DeleteImage(string relativeUrl);

    /// <summary>Allowed image MIME types.</summary>
    static readonly HashSet<string> AllowedImageTypes = ["image/jpeg", "image/png", "image/webp"];
}

public class FileUploadService : IFileUploadService
{
    private readonly IWebHostEnvironment _env;
    private readonly ILogger<FileUploadService> _logger;

    private const long MaxFileSizeBytes = 20 * 1024 * 1024; // 20 MB

    public FileUploadService(IWebHostEnvironment env, ILogger<FileUploadService> logger)
    {
        _env = env;
        _logger = logger;
    }

    public async Task<string> SaveImageAsync(IFormFile file, string module, string category)
    {
        // ── Validation ────────────────────────────────────────────────────────
        if (file is null || file.Length == 0)
            throw new ArgumentException("No file provided or file is empty");

        if (file.Length > MaxFileSizeBytes)
            throw new ArgumentException($"File size {file.Length / 1024 / 1024}MB exceeds the 20MB limit");

        var contentType = file.ContentType?.ToLowerInvariant();
        if (contentType is null || !IFileUploadService.AllowedImageTypes.Contains(contentType))
            throw new ArgumentException(
                $"Invalid file type '{contentType}'. Allowed types: jpeg, png, webp");

        // ── Save ──────────────────────────────────────────────────────────────
        var ext = Path.GetExtension(file.FileName).ToLowerInvariant();
        var fileName = $"{Guid.NewGuid()}{ext}";
        var folder = Path.Combine(_env.WebRootPath ?? "wwwroot", "uploads", module, category);
        Directory.CreateDirectory(folder);
        var fullPath = Path.Combine(folder, fileName);

        await using var stream = new FileStream(fullPath, FileMode.Create, FileAccess.Write, FileShare.None);
        await file.CopyToAsync(stream);

        var relativeUrl = $"/uploads/{module}/{category}/{fileName}";
        _logger.LogInformation("File saved: {Url}", relativeUrl);
        return relativeUrl;
    }

    public void DeleteImage(string relativeUrl)
    {
        if (string.IsNullOrWhiteSpace(relativeUrl)) return;
        var fullPath = Path.Combine(_env.WebRootPath ?? "wwwroot",
            relativeUrl.TrimStart('/').Replace('/', Path.DirectorySeparatorChar));
        if (File.Exists(fullPath))
        {
            File.Delete(fullPath);
            _logger.LogInformation("File deleted: {Url}", relativeUrl);
        }
    }
}
