/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */


namespace Agromind_Core_API.Modules.Auth.DTOs;

/// <summary>DTO for login enriched with device context</summary>
public class LoginWithDeviceDto : LoginDto
{
    public string? DeviceInfo { get; set; }
    public string? IpAddress { get; set; }
    public bool InvalidateOtherSessions { get; set; } = false;
}
