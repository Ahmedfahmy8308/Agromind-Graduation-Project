param(
  [string]$Server = 'root@72.60.233.138',
  [string]$RemoteRoot = '/var/www/agromind/mobile/releases',
  [string]$ApiBaseUrl = 'https://agromind.ufuq-tech.com/backend/core'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Define path constants
$scriptRoot = $PSScriptRoot
if (-not $scriptRoot) {
    $scriptRoot = Get-Location
}
$mobileRoot = (Resolve-Path (Join-Path $scriptRoot "..")).Path
$templateRoot = Join-Path $scriptRoot "templates"
$localReleasesRoot = "C:\Users\ahmed\Desktop\Agromind\Mobile\build\mobile-releases"
$configPath = Join-Path $scriptRoot "publish_config.json"

# Default configuration values
$version = "1.0.0"
$buildNumber = "1"
$displayName = ""
$description = ""
$security = "secure"
$overrideExisting = $false
$publishToServer = $true
$buildAndroidApk = $true
$buildAndroidAab = $true
$buildIos = $false

# Helper: Format File Size
function Format-FileSize {
    param([long]$Bytes)
    if ($Bytes -ge 1GB) { return "{0:N2} GB" -f ($Bytes / 1GB) }
    if ($Bytes -ge 1MB) { return "{0:N2} MB" -f ($Bytes / 1MB) }
    if ($Bytes -ge 1KB) { return "{0:N2} KB" -f ($Bytes / 1KB) }
    return "$Bytes B"
}

# Helper: Get Cairo Time
function Get-CairoTime {
    try {
        $tz = $null
        try { $tz = [System.TimeZoneInfo]::FindSystemTimeZoneById('Egypt Standard Time') } catch { }
        if (-not $tz) {
            try { $tz = [System.TimeZoneInfo]::FindSystemTimeZoneById('Africa/Cairo') } catch { }
        }
        if ($tz) {
            $cairo = [System.TimeZoneInfo]::ConvertTimeFromUtc((Get-Date).ToUniversalTime(), $tz)
        } else {
            $cairo = (Get-Date).ToUniversalTime().AddHours(2)
        }
        return $cairo.ToString('yyyy-MM-dd HH:mm:ss')
    } catch {
        return (Get-Date).ToString('yyyy-MM-dd HH:mm:ss')
    }
}

# Helper: Find Latest Built Artifact File
function Find-LatestArtifactFile {
    param(
        [string]$SearchRoot,
        [string]$Pattern
    )
    if (-not (Test-Path $SearchRoot)) { return $null }
    return Get-ChildItem -Path $SearchRoot -Recurse -File -Filter $Pattern -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending |
        Select-Object -First 1
}

# Helper: Check Remote Path Existence
function Test-RemotePath {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [string]$TestFlag = "-e"
    )
    & ssh -o BatchMode=yes -o StrictHostKeyChecking=no $Server "test $TestFlag '$Path'" 2>&1 | Out-Null
    return ($LASTEXITCODE -eq 0)
}

# Helper: Update Publish Progress
function Update-PublishProgress {
    param(
        [string]$Status,
        [int]$Percent
    )
    Write-Host "==> $Status ($Percent%)" -ForegroundColor Cyan
    Write-Progress -Activity "Agromind Release Publishing" -Status $Status -PercentComplete $Percent
}

# 1. Load Configuration
if (Test-Path $configPath) {
    try {
        $cfg = Get-Content -Path $configPath -Raw | ConvertFrom-Json -ErrorAction Stop
        if ($cfg.PSObject.Properties.Name -contains 'name') { $displayName = [string]$cfg.name }
        if ($cfg.PSObject.Properties.Name -contains 'version') { $version = [string]$cfg.version }
        if ($cfg.PSObject.Properties.Name -contains 'buildNumber') { $buildNumber = [string]$cfg.buildNumber }
        if ($cfg.PSObject.Properties.Name -contains 'description') { $description = [string]$cfg.description }
        if ($cfg.PSObject.Properties.Name -contains 'security') { $security = [string]$cfg.security }
        if ($cfg.PSObject.Properties.Name -contains 'overrideExisting') { $overrideExisting = [bool]$cfg.overrideExisting }
        if ($cfg.PSObject.Properties.Name -contains 'publishToServer') { $publishToServer = [bool]$cfg.publishToServer }
        if ($cfg.PSObject.Properties.Name -contains 'build' -and $null -ne $cfg.build) {
            if ($cfg.build.PSObject.Properties.Name -contains 'androidApk') { $buildAndroidApk = [bool]$cfg.build.androidApk }
            if ($cfg.build.PSObject.Properties.Name -contains 'androidAab') { $buildAndroidAab = [bool]$cfg.build.androidAab }
            if ($cfg.build.PSObject.Properties.Name -contains 'ios') { $buildIos = [bool]$cfg.build.ios }
        }
        Write-Host "==> Loaded configuration from $configPath" -ForegroundColor Cyan
    } catch {
        Write-Host "[warn] Failed to parse publish_config.json: $($_.Exception.Message)" -ForegroundColor Yellow
    }
} else {
    Write-Host "[warn] publish_config.json not found. Using default parameters." -ForegroundColor Yellow
}

if ([string]::IsNullOrWhiteSpace($displayName)) {
    $displayName = "v$version-b$buildNumber"
}

$isWindows = $env:OS -eq "Windows_NT"
if ($buildIos -and $isWindows) {
    Write-Host "[warn] iOS build is enabled, but building for iOS requires macOS. Skipping iOS build." -ForegroundColor Yellow
    $buildIos = $false
}

Write-Host "==> Effective Settings: APK=$buildAndroidApk, AAB=$buildAndroidAab, iOS=$buildIos, PublishToServer=$publishToServer, OverrideExisting=$overrideExisting" -ForegroundColor Cyan

# 2. Server Directories Check
if ($publishToServer) {
    Update-PublishProgress -Status "Checking SSH connection and server folders..." -Percent 5
    # Test SSH Connection
    & ssh -o BatchMode=yes -o StrictHostKeyChecking=no -o ConnectTimeout=5 $Server "echo 'ping'" 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        throw "Failed to connect to server via SSH at $Server. Please verify your SSH configuration and connection."
    }

    # Ensure remote directory exists
    & ssh -o BatchMode=yes -o StrictHostKeyChecking=no $Server "mkdir -p '$RemoteRoot'" 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        throw "Failed to create remote directory $RemoteRoot on the server."
    }

    # Ensure remote directory is writable
    if (-not (Test-RemotePath -Path $RemoteRoot -TestFlag "-w")) {
        throw "The remote path $RemoteRoot is not writable. Please check permissions."
    }
    Write-Host "Server connection and directories verified successfully." -ForegroundColor Green

    # 3. Check and Initialize Root index.html and releases.json if not present
    Update-PublishProgress -Status "Checking if root index.html is present on the server..." -Percent 8
    if (-not (Test-RemotePath -Path "$RemoteRoot/index.html" -TestFlag "-f")) {
        Write-Host "Root index.html is missing on the server. Uploading index.html and releases.json..." -ForegroundColor Yellow
        
        # Render root-index.html
        $rootIndexTemplatePath = Join-Path $templateRoot "root-index.html"
        if (-not (Test-Path $rootIndexTemplatePath)) {
            throw "Root index template not found at $rootIndexTemplatePath"
        }
        $rootIndexText = Get-Content -Path $rootIndexTemplatePath -Raw
        $rootIndexText = $rootIndexText.Replace("{{RELEASES_JSON}}", "releases.json")
        $rootIndexText = $rootIndexText.Replace("{{ROOT_PATH}}", $RemoteRoot)
        
        $tempIndexPath = Join-Path $env:TEMP "index.html"
        Set-Content -Path $tempIndexPath -Value $rootIndexText -Encoding UTF8
        
        # Upload index.html
        & scp -o BatchMode=yes -o StrictHostKeyChecking=no $tempIndexPath ($Server + ":" + $RemoteRoot + "/index.html")
        Remove-Item -Path $tempIndexPath -Force -ErrorAction SilentlyContinue
        if ($LASTEXITCODE -ne 0) {
            throw "Failed to upload root index.html to server."
        }
        
        # Upload templates/releases.json
        $localCatalogPath = Join-Path $templateRoot "releases.json"
        if (Test-Path $localCatalogPath) {
            & scp -o BatchMode=yes -o StrictHostKeyChecking=no $localCatalogPath ($Server + ":" + $RemoteRoot + "/releases.json")
            if ($LASTEXITCODE -ne 0) {
                throw "Failed to upload root releases.json to server."
            }
        }
        Write-Host "Successfully initialized root index.html and releases.json on the server." -ForegroundColor Green
    } else {
        Write-Host "Root index.html already exists on the server." -ForegroundColor Green
    }
}

# 4. Compile and Package
$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$releaseFolderName = if ([string]::IsNullOrWhiteSpace($buildNumber)) { "v$version" } else { "v$version-b$buildNumber" }
$releaseFolder = Join-Path $localReleasesRoot $releaseFolderName
$androidFolder = Join-Path $releaseFolder "android"
$iosFolder = Join-Path $releaseFolder "ios"

if (Test-Path $releaseFolder) {
    if ($overrideExisting) {
        Write-Host "==> Local release folder already exists and overrideExisting is true. Deleting..." -ForegroundColor Cyan
        Remove-Item -Path $releaseFolder -Recurse -Force
    } else {
        $releaseFolderName = if ([string]::IsNullOrWhiteSpace($buildNumber)) { "${timestamp}__v${version}" } else { "${timestamp}__v${version}-b${buildNumber}" }
        $releaseFolder = Join-Path $localReleasesRoot $releaseFolderName
        $androidFolder = Join-Path $releaseFolder "android"
        $iosFolder = Join-Path $releaseFolder "ios"
    }
}

# Create local directories
New-Item -ItemType Directory -Path $releaseFolder -Force | Out-Null
if ($buildAndroidApk -or $buildAndroidAab) {
    New-Item -ItemType Directory -Path $androidFolder -Force | Out-Null
}
if ($buildIos) {
    New-Item -ItemType Directory -Path $iosFolder -Force | Out-Null
}

Update-PublishProgress -Status "Resolving Flutter dependencies..." -Percent 12
Push-Location $mobileRoot
try {
    & flutter pub get > $null
    if ($LASTEXITCODE -ne 0) {
        throw "flutter pub get failed with exit code $LASTEXITCODE"
    }
} finally {
    Pop-Location
}

$artifacts = @()
$dartDefineArg = "API_BASE_URL=$ApiBaseUrl"

# Build Android APK
if ($buildAndroidApk) {
    Update-PublishProgress -Status "Building Android APK..." -Percent 25
    Push-Location $mobileRoot
    try {
        $apkArgs = @('build', 'apk', '--release')
        if (-not [string]::IsNullOrWhiteSpace($version)) {
            $apkArgs += @('--build-name', $version)
        }
        if (-not [string]::IsNullOrWhiteSpace($buildNumber)) {
            $apkArgs += @('--build-number', $buildNumber)
        }
        $apkArgs += @('--dart-define', $dartDefineArg)

        & flutter $apkArgs
        if ($LASTEXITCODE -ne 0) {
            throw "flutter build apk failed with exit code $LASTEXITCODE"
        }
    } finally {
        Pop-Location
    }

    $apkSource = Join-Path $mobileRoot "build/app/outputs/flutter-apk/app-release.apk"
    if (-not (Test-Path $apkSource)) {
        $fallback = Find-LatestArtifactFile -SearchRoot (Join-Path $mobileRoot "build") -Pattern "app-release.apk"
        if ($null -ne $fallback) {
            $apkSource = $fallback.FullName
        }
    }

    if (Test-Path $apkSource) {
        $apkTargetName = if ([string]::IsNullOrWhiteSpace($buildNumber)) { "agromind-v$version.apk" } else { "agromind-v$version-b$buildNumber.apk" }
        $apkTarget = Join-Path $androidFolder $apkTargetName
        Copy-Item -Path $apkSource -Destination $apkTarget -Force
        $fileInfo = Get-Item $apkTarget
        $artifacts += [pscustomobject]@{
            Label = "Android APK"
            FileName = $fileInfo.Name
            Href = "./android/$($fileInfo.Name)"
            SizeLabel = Format-FileSize $fileInfo.Length
            Tone = "android"
        }
        Write-Host "Successfully packaged Android APK: $apkTarget" -ForegroundColor Green
    } else {
        throw "Could not find built Android APK at $apkSource"
    }
}

# Build Android App Bundle (AAB)
if ($buildAndroidAab) {
    Update-PublishProgress -Status "Building Android App Bundle (AAB)..." -Percent 55
    Push-Location $mobileRoot
    try {
        $aabArgs = @('build', 'appbundle', '--release')
        if (-not [string]::IsNullOrWhiteSpace($version)) {
            $aabArgs += @('--build-name', $version)
        }
        if (-not [string]::IsNullOrWhiteSpace($buildNumber)) {
            $aabArgs += @('--build-number', $buildNumber)
        }
        $aabArgs += @('--dart-define', $dartDefineArg)

        & flutter $aabArgs
        if ($LASTEXITCODE -ne 0) {
            throw "flutter build appbundle failed with exit code $LASTEXITCODE"
        }
    } finally {
        Pop-Location
    }

    $aabSource = Join-Path $mobileRoot "build/app/outputs/bundle/release/app-release.aab"
    if (-not (Test-Path $aabSource)) {
        $fallback = Find-LatestArtifactFile -SearchRoot (Join-Path $mobileRoot "build") -Pattern "app-release.aab"
        if ($null -ne $fallback) {
            $aabSource = $fallback.FullName
        }
    }

    if (Test-Path $aabSource) {
        $aabTargetName = if ([string]::IsNullOrWhiteSpace($buildNumber)) { "agromind-v$version.aab" } else { "agromind-v$version-b$buildNumber.aab" }
        $aabTarget = Join-Path $androidFolder $aabTargetName
        Copy-Item -Path $aabSource -Destination $aabTarget -Force
        $fileInfo = Get-Item $aabTarget
        $artifacts += [pscustomobject]@{
            Label = "Android AAB"
            FileName = $fileInfo.Name
            Href = "./android/$($fileInfo.Name)"
            SizeLabel = Format-FileSize $fileInfo.Length
            Tone = "bundle"
        }
        Write-Host "Successfully packaged Android AAB: $aabTarget" -ForegroundColor Green
    } else {
        throw "Could not find built Android AAB at $aabSource"
    }
}

# Build iOS IPA (on macOS only)
if ($buildIos) {
    Update-PublishProgress -Status "Building iOS IPA..." -Percent 75
    Push-Location $mobileRoot
    try {
        $iosArgs = @('build', 'ipa', '--release', '--export-method', 'ad-hoc')
        if (-not [string]::IsNullOrWhiteSpace($version)) {
            $iosArgs += @('--build-name', $version)
        }
        if (-not [string]::IsNullOrWhiteSpace($buildNumber)) {
            $iosArgs += @('--build-number', $buildNumber)
        }
        $iosArgs += @('--dart-define', $dartDefineArg)

        & flutter $iosArgs
        if ($LASTEXITCODE -ne 0) {
            throw "flutter build ipa failed with exit code $LASTEXITCODE"
        }
    } finally {
        Pop-Location
    }

    $ipaRoot = Join-Path $mobileRoot "build/ios/ipa"
    $ipaFile = Get-ChildItem -Path $ipaRoot -Filter "*.ipa" -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($null -ne $ipaFile) {
        $ipaTargetName = if ([string]::IsNullOrWhiteSpace($buildNumber)) { "agromind-v$version.ipa" } else { "agromind-v$version-b$buildNumber.ipa" }
        $ipaTarget = Join-Path $iosFolder $ipaTargetName
        Copy-Item -Path $ipaFile.FullName -Destination $ipaTarget -Force
        $fileInfo = Get-Item $ipaTarget
        $artifacts += [pscustomobject]@{
            Label = "iOS IPA"
            FileName = $fileInfo.Name
            Href = "./ios/$($fileInfo.Name)"
            SizeLabel = Format-FileSize $fileInfo.Length
            Tone = "ios"
        }
        Write-Host "Successfully packaged iOS IPA: $ipaTarget" -ForegroundColor Green
    } else {
        throw "Could not find built iOS IPA in $ipaRoot"
    }
}

# 5. Generate Release Page HTML & Metadata
Update-PublishProgress -Status "Generating release page index.html and release.json..." -Percent 90
$releasePageTemplatePath = Join-Path $templateRoot "release-page.html"
if (-not (Test-Path $releasePageTemplatePath)) {
    throw "Release page template not found at $releasePageTemplatePath"
}
Copy-Item -Path $releasePageTemplatePath -Destination (Join-Path $releaseFolder "index.html") -Force

$releaseMeta = [ordered]@{
    name = $releaseFolderName
    displayName = $displayName
    version = $version
    buildNumber = $buildNumber
    generated = $timestamp
    generatedLocalCairo = Get-CairoTime
    description = $description
    security = $security
    apiBaseUrl = $ApiBaseUrl
    artifacts = $artifacts
}
Set-Content -Path (Join-Path $releaseFolder "release.json") -Value ($releaseMeta | ConvertTo-Json -Depth 6) -Encoding UTF8

# 6. Publish and Update Catalog
if ($publishToServer) {
    if ($overrideExisting) {
        Write-Host "==> Removing remote release folder if overrideExisting is enabled..." -ForegroundColor Cyan
        & ssh -o BatchMode=yes -o StrictHostKeyChecking=no $Server "rm -rf '$RemoteRoot/$releaseFolderName'" 2>&1 | Out-Null
    }

    Update-PublishProgress -Status "Uploading release folder to server..." -Percent 93
    & scp -o BatchMode=yes -o StrictHostKeyChecking=no -r $releaseFolder ($Server + ":" + $RemoteRoot + "/")
    if ($LASTEXITCODE -ne 0) {
        throw "Failed to upload release folder to server."
    }

    # Update Local Catalog
    Write-Host "==> Updating local release catalog..." -ForegroundColor Cyan
    $localCatalogPath = Join-Path $templateRoot "releases.json"
    $catalog = @()
    if (Test-Path $localCatalogPath) {
        $catalogJson = Get-Content -Path $localCatalogPath -Raw
        if (-not [string]::IsNullOrWhiteSpace($catalogJson)) {
            try {
                $catalog = @($catalogJson | ConvertFrom-Json -ErrorAction Stop)
            } catch {
                Write-Host "[warn] Failed to parse local releases.json. Resetting catalog." -ForegroundColor Yellow
            }
        }
    }

    # Merge entries
    $entries = @()
    if ($null -ne $catalog) {
        foreach ($item in $catalog) {
            if ($null -ne $item) {
                $itemName = $null
                if ($item.PSObject.Properties.Name -contains 'name') {
                    $itemName = $item.name
                }
                if ($itemName -ne $releaseFolderName) {
                    $entries += $item
                }
            }
        }
    }
    $entries += [pscustomobject]$releaseMeta

    # Sort catalog descending
    $sortedEntries = @($entries | Sort-Object -Property @{ Expression = 'generated'; Descending = $true }, @{ Expression = 'name'; Descending = $true })
    $catalogJsonOutput = $sortedEntries | ConvertTo-Json -Depth 6
    if ($sortedEntries.Count -eq 1) {
        $catalogJsonOutput = "[$catalogJsonOutput]"
    } elseif ($sortedEntries.Count -eq 0) {
        $catalogJsonOutput = "[]"
    }
    Set-Content -Path $localCatalogPath -Value $catalogJsonOutput -Encoding UTF8

    # Upload updated releases.json
    Update-PublishProgress -Status "Uploading updated releases.json to server..." -Percent 97
    & scp -o BatchMode=yes -o StrictHostKeyChecking=no $localCatalogPath ($Server + ":" + $RemoteRoot + "/releases.json")
    if ($LASTEXITCODE -ne 0) {
        throw "Failed to upload releases.json to server."
    }

    # Normalize server permissions
    Write-Host "==> Normalizing server permissions..." -ForegroundColor Cyan
    & ssh -o BatchMode=yes -o StrictHostKeyChecking=no $Server "chmod -R a+rX '$RemoteRoot'" 2>&1 | Out-Null

    # 7. Post-Upload Verification Check
    Update-PublishProgress -Status "Verifying files on the server..." -Percent 99
    $indexExists = Test-RemotePath -Path "$RemoteRoot/index.html" -TestFlag "-f"
    $jsonExists = Test-RemotePath -Path "$RemoteRoot/releases.json" -TestFlag "-f"
    $releaseFolderExists = Test-RemotePath -Path "$RemoteRoot/$releaseFolderName" -TestFlag "-d"
    $releaseJsonExists = Test-RemotePath -Path "$RemoteRoot/$releaseFolderName/release.json" -TestFlag "-f"

    if ($indexExists -and $jsonExists -and $releaseFolderExists -and $releaseJsonExists) {
        Write-Host "==> SUCCESS: Everything verified successfully on the server!" -ForegroundColor Green
    } else {
        Write-Host "==> ERROR: Verification failed! Some files or directories are missing on the server." -ForegroundColor Red
        Write-Host "  - Root index.html: $(if ($indexExists) { 'Present' } else { 'MISSING' })" -ForegroundColor Yellow
        Write-Host "  - Root releases.json: $(if ($jsonExists) { 'Present' } else { 'MISSING' })" -ForegroundColor Yellow
        Write-Host "  - Release directory: $(if ($releaseFolderExists) { 'Present' } else { 'MISSING' })" -ForegroundColor Yellow
        Write-Host "  - Release metadata json: $(if ($releaseJsonExists) { 'Present' } else { 'MISSING' })" -ForegroundColor Yellow
        throw "Publish verification failed"
    }
}

# Complete
Write-Progress -Activity "Agromind Release Publishing" -Completed
Write-Host "==> Release build completed successfully!" -ForegroundColor Green
Write-Host "Local release folder: $releaseFolder" -ForegroundColor Green
if ($publishToServer) {
    Write-Host "Server releases root: $RemoteRoot" -ForegroundColor Green
}
