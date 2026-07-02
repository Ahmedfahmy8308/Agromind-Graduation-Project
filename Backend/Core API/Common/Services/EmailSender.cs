/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

using System.Net;
using System.Net.Mail;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Logging;

namespace Agromind_Core_API.Common.Services;

/// <summary>
/// Service to send emails using SMTP.
/// </summary>
public interface IEmailSender
{
    /// <summary>
    /// Sends an email message asynchronously.
    /// </summary>
    /// <param name="to">Recipient email address.</param>
    /// <param name="subject">Email subject.</param>
    /// <param name="body">Email message body (HTML supported).</param>
    Task SendAsync(string to, string subject, string body);

    /// <summary>
    /// Generates a standardized HTML email template.
    /// </summary>
    string BuildTemplate(string title, string heading, string message, string? buttonText = null, string? buttonUrl = null);
}

public class EmailSender : IEmailSender
{
    private readonly IConfiguration _configuration;
    private readonly ILogger<EmailSender> _logger;

    public EmailSender(IConfiguration configuration, ILogger<EmailSender> logger)
    {
        _configuration = configuration ?? throw new ArgumentNullException(nameof(configuration));
        _logger = logger ?? throw new ArgumentNullException(nameof(logger));
    }

    public async Task SendAsync(string to, string subject, string body)
    {
        if (string.IsNullOrWhiteSpace(to))
            throw new ArgumentException("Recipient email address cannot be null or empty", nameof(to));

        var host = _configuration["Smtp:Host"] ?? throw new InvalidOperationException("SMTP Host is not configured in appsettings.");
        var portStr = _configuration["Smtp:Port"] ?? throw new InvalidOperationException("SMTP Port is not configured in appsettings.");
        var username = _configuration["Smtp:Username"] ?? throw new InvalidOperationException("SMTP Username is not configured in appsettings.");
        var password = _configuration["Smtp:Password"] ?? throw new InvalidOperationException("SMTP Password is not configured in appsettings.");
        var fromEmail = _configuration["Smtp:FromEmail"] ?? username;
        var fromName = _configuration["Smtp:FromName"] ?? "Agromind";

        if (!int.TryParse(portStr, out var port))
        {
            port = 587; // Default to TLS port
        }

        using var client = new SmtpClient(host, port)
        {
            Credentials = new NetworkCredential(username, password),
            EnableSsl = true
        };

        var mailMessage = new MailMessage
        {
            From = new MailAddress(fromEmail, fromName),
            Subject = subject,
            Body = body,
            IsBodyHtml = true
        };
        mailMessage.To.Add(to);

        try
        {
            _logger.LogInformation("Attempting to send email to {To} via {Host}:{Port} with subject '{Subject}'", to, host, port, subject);
            await client.SendMailAsync(mailMessage);
            _logger.LogInformation("Successfully sent email to {To}", to);
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Failed to send email to {To} via SMTP", to);
            throw;
        }
    }

    public string BuildTemplate(string title, string heading, string message, string? buttonText = null, string? buttonUrl = null)
    {
        var buttonHtml = string.IsNullOrEmpty(buttonText) || string.IsNullOrEmpty(buttonUrl)
            ? ""
            : $@"<div class='button-wrapper'>
                    <a href='{buttonUrl}' class='button' target='_blank'>{buttonText}</a>
                 </div>";

        return $@"<!DOCTYPE html>
<html>
<head>
    <meta charset='utf-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <title>{title}</title>
    <style>
        body {{
            font-family: 'Segoe UI', -apple-system, BlinkMacSystemFont, Roboto, Helvetica, Arial, sans-serif;
            background-color: #f6f9fc;
            margin: 0;
            padding: 0;
            -webkit-font-smoothing: antialiased;
            -moz-osx-font-smoothing: grayscale;
        }}
        .wrapper {{
            width: 100%;
            background-color: #f6f9fc;
            padding: 40px 0;
        }}
        .container {{
            max-width: 580px;
            margin: 0 auto;
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            border: 1px solid #eef2f5;
        }}
        .header {{
            background: linear-gradient(135deg, #1f2d3d 0%, #111b27 100%);
            padding: 30px;
            text-align: center;
        }}
        .header h1 {{
            color: #ffffff;
            margin: 0;
            font-size: 24px;
            font-weight: 600;
            letter-spacing: 0.5px;
        }}
        .header h1 span {{
            color: #6EC84A;
        }}
        .content {{
            padding: 40px 35px;
        }}
        .content h2 {{
            color: #1a202c;
            font-size: 20px;
            font-weight: 600;
            margin-top: 0;
            margin-bottom: 20px;
        }}
        .content p {{
            color: #4a5568;
            font-size: 16px;
            line-height: 1.6;
            margin-top: 0;
            margin-bottom: 25px;
        }}
        .button-wrapper {{
            text-align: center;
            margin: 35px 0;
        }}
        .button {{
            display: inline-block;
            background-color: #6EC84A;
            color: #ffffff !important;
            font-size: 16px;
            font-weight: 600;
            text-decoration: none;
            padding: 14px 32px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(110, 200, 74, 0.2);
        }}
        .footer {{
            background-color: #fafbfc;
            padding: 25px 35px;
            text-align: center;
            border-top: 1px solid #eef2f5;
        }}
        .footer p {{
            color: #718096;
            font-size: 13px;
            line-height: 1.5;
            margin: 0;
        }}
        .footer a {{
            color: #6EC84A;
            text-decoration: none;
        }}
    </style>
</head>
<body>
    <div class='wrapper'>
        <div class='container'>
            <div class='header'>
                <h1>Agro<span>mind</span></h1>
            </div>
            <div class='content'>
                <h2>{heading}</h2>
                <p>{message}</p>
                {buttonHtml}
            </div>
            <div class='footer'>
                <p>Copyright &copy; 2026 Agromind Team. All rights reserved.</p>
                <p style='margin-top: 5px;'>Faculty of Computers and Information, Kafrelsheikh University</p>
                <p style='margin-top: 10px; font-size: 11px; color: #a0aec0;'>If you received this in error, please disregard it or <a href='mailto:support@ufuq-tech.com'>contact support</a>.</p>
            </div>
        </div>
    </div>
</body>
</html>";
    }
}
