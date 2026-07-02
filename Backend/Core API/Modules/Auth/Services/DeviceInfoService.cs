/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


using System.Text.RegularExpressions;

namespace Agromind_Core_API.Modules.Auth.Services;

/// <summary>
/// Parses User-Agent strings to extract readable device, browser, and OS names
/// </summary>
public class DeviceInfoService
{
    public DeviceInfo ParseUserAgent(string? userAgent)
    {
        if (string.IsNullOrEmpty(userAgent))
            return new DeviceInfo { DeviceName = "Unknown Device", Browser = "Unknown Browser", OperatingSystem = "Unknown OS" };

        var deviceInfo = new DeviceInfo
        {
            OperatingSystem = ParseOperatingSystem(userAgent),
            Browser = ParseBrowser(userAgent)
        };
        deviceInfo.DeviceName = GenerateDeviceName(deviceInfo.OperatingSystem, deviceInfo.Browser);
        return deviceInfo;
    }

    private static string ParseOperatingSystem(string userAgent)
    {
        var osPatterns = new Dictionary<string, string>
        {
            { @"Windows NT 10\.0", "Windows 10/11" },
            { @"Windows NT 6\.3",  "Windows 8.1"   },
            { @"Windows NT 6\.2",  "Windows 8"     },
            { @"Windows NT 6\.1",  "Windows 7"     },
            { @"Mac OS X [\d_]+",  "macOS"         },
            { @"iPhone OS [\d_]+", "iOS"           },
            { @"Android [\d\.]+",  "Android"       },
            { @"Linux",            "Linux"         },
            { @"CrOS",             "Chrome OS"     }
        };

        foreach (var (pattern, name) in osPatterns)
        {
            if (!Regex.IsMatch(userAgent, pattern, RegexOptions.IgnoreCase)) continue;

            if (name == "Android")
            {
                var m = Regex.Match(userAgent, @"Android ([\d\.]+)", RegexOptions.IgnoreCase);
                return m.Success ? $"Android {m.Groups[1].Value}" : "Android";
            }
            return name;
        }
        return "Unknown OS";
    }

    private static string ParseBrowser(string userAgent)
    {
        var browserPatterns = new Dictionary<string, string>
        {
            { @"Edg/([\d\.]+)",          "Microsoft Edge"    },
            { @"Chrome/([\d\.]+)",       "Google Chrome"     },
            { @"Firefox/([\d\.]+)",      "Mozilla Firefox"   },
            { @"Safari/([\d\.]+)",       "Safari"            },
            { @"Opera/([\d\.]+)",        "Opera"             },
            { @"MSIE ([\d\.]+)",         "Internet Explorer" },
            { @"Trident.*rv:([\d\.]+)",  "Internet Explorer" }
        };

        foreach (var (pattern, name) in browserPatterns)
        {
            var match = Regex.Match(userAgent, pattern, RegexOptions.IgnoreCase);
            if (!match.Success) continue;
            var major = match.Groups[1].Value.Split('.')[0];
            return $"{name} {major}";
        }

        return Regex.IsMatch(userAgent, @"Mobile|iPhone|iPad|Android", RegexOptions.IgnoreCase)
            ? "Mobile Browser"
            : "Unknown Browser";
    }

    private static string GenerateDeviceName(string os, string browser)
    {
        if (os.Contains("iOS")) return browser.Contains("Safari") ? "iPhone/iPad" : "iOS Device";
        if (os.Contains("Android")) return "Android Device";
        if (os.Contains("Windows")) return $"Windows Computer ({browser})";
        if (os.Contains("macOS")) return $"Mac ({browser})";
        if (os.Contains("Linux")) return $"Linux Computer ({browser})";
        return $"{os} ({browser})";
    }
}

/// <summary>Parsed device information</summary>
public class DeviceInfo
{
    public string DeviceName { get; set; } = string.Empty;
    public string Browser { get; set; } = string.Empty;
    public string OperatingSystem { get; set; } = string.Empty;
}
