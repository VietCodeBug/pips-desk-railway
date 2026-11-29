<#
.SYNOPSIS
    Repeatable Windows x64 ZIP build script for Pip's Desk Railway (Godot 4.7.2-stable Standard).

.DESCRIPTION
    Exports the Godot project headlessly for Windows x64, optionally smoke-tests the
    exported binary, writes BUILD_MANIFEST.json and README-RUN.txt, packages a clean
    distributable ZIP, and generates a .sha256 checksum file.

.EXAMPLE
    .\tools\build_win64_zip.ps1 -Channel internal -Version 0.1.0
    .\tools\build_win64_zip.ps1 -Channel release -Version 0.1.0
#>
[CmdletBinding()]
param(
    [string]$Version = "0.1.0",

    [ValidateSet("internal", "candidate", "release")]
    [string]$Channel = "internal",

    [ValidateSet("release", "debug")]
    [string]$Mode = "release",

    [string]$Preset = "Windows Desktop",

    [string]$GodotBin = "",

    [string]$TemplateDir = "",

    [string]$OutDir = "",

    [switch]$DownloadTemplates,

    [switch]$AllowDirty,

    [bool]$SmokeTest = $true
)

$ErrorActionPreference = "Stop"
$RequiredGodotPrefix = "4.7.2.stable"

function Resolve-GodotBinary {
    param([string]$ExplicitPath)

    $candidates = @()
    if ($ExplicitPath) { $candidates += $ExplicitPath }
    if ($env:GODOT_BIN) { $candidates += $env:GODOT_BIN }

    $cmd = Get-Command "godot" -ErrorAction SilentlyContinue
    if ($cmd) { $candidates += $cmd.Source }
    $cmdConsole = Get-Command "godot4" -ErrorAction SilentlyContinue
    if ($cmdConsole) { $candidates += $cmdConsole.Source }

    $candidates += @(
        "D:\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe",
        "D:\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64.exe",
        "$env:ProgramFiles\Godot\Godot_v4.7.2-stable_win64_console.exe",
        "$env:LOCALAPPDATA\Godot\Godot_v4.7.2-stable_win64_console.exe"
    )

    foreach ($c in $candidates) {
        if ($c -and (Test-Path $c -PathType Leaf)) {
            return (Resolve-Path $c).Path
        }
    }
    throw "Godot $RequiredGodotPrefix Standard binary not found. Pass -GodotBin or set GODOT_BIN."
}

function Ensure-ExportTemplates {
    param(
        [string]$ExplicitTemplateDir,
        [string]$StagingAppData,
        [string]$ExportMode,
        [switch]$AllowDownload
    )

    $requiredFile = if ($ExportMode -eq "debug") { "windows_debug_x86_64.exe" } else { "windows_release_x86_64.exe" }
    $defaultUserTplDir = Join-Path $env:APPDATA "Godot\export_templates\$RequiredGodotPrefix"

    $sourceDir = $null
    if ($ExplicitTemplateDir) {
        if (-not (Test-Path (Join-Path $ExplicitTemplateDir $requiredFile))) {
            throw "Specified -TemplateDir '$ExplicitTemplateDir' does not contain $requiredFile."
        }
        $sourceDir = (Resolve-Path $ExplicitTemplateDir).Path
    }
    elseif ($env:GODOT_TEMPLATE_DIR -and (Test-Path (Join-Path $env:GODOT_TEMPLATE_DIR $requiredFile))) {
        $sourceDir = (Resolve-Path $env:GODOT_TEMPLATE_DIR).Path
    }
    elseif (Test-Path (Join-Path $defaultUserTplDir $requiredFile)) {
        Write-Host "[Templates] Using installed user templates: $defaultUserTplDir"
        return @{ UseSystemAppData = $true; TemplateSource = $defaultUserTplDir }
    }
    elseif (Test-Path (Join-Path "D:\3DResturant\tools\windows-templates\templates" $requiredFile)) {
        $sourceDir = "D:\3DResturant\tools\windows-templates\templates"
    }

    $isolatedTplDir = Join-Path $StagingAppData "Godot\export_templates\$RequiredGodotPrefix"
    New-Item -ItemType Directory -Force -Path $isolatedTplDir | Out-Null

    if ($sourceDir) {
        $verFile = Join-Path $sourceDir "version.txt"
        if (Test-Path $verFile) {
            $tplVer = (Get-Content $verFile -Raw).Trim()
            if ($tplVer -ne $RequiredGodotPrefix) {
                throw "Template version mismatch in '$sourceDir': found '$tplVer', expected '$RequiredGodotPrefix'."
            }
        }
        Copy-Item (Join-Path $sourceDir "*") $isolatedTplDir -Force
        Write-Host "[Templates] Staged templates from '$sourceDir' into isolated APPDATA: $isolatedTplDir"
        return @{ UseSystemAppData = $false; TemplateSource = $sourceDir; StagedDir = $isolatedTplDir }
    }

    if ($AllowDownload) {
        $tpzUrl = "https://github.com/godotengine/godot/releases/download/4.7.2-stable/Godot_v4.7.2-stable_export_templates.tpz"
        $tpzZip = Join-Path $StagingAppData "Godot_v4.7.2-stable_export_templates.zip"
        $extractDir = Join-Path $StagingAppData "tpz_extract"
        Write-Host "[Templates] Downloading official $RequiredGodotPrefix export templates..."
        Invoke-WebRequest -Uri $tpzUrl -OutFile $tpzZip -UseBasicParsing
        Expand-Archive -Path $tpzZip -DestinationPath $extractDir -Force
        Copy-Item (Join-Path $extractDir "templates\*") $isolatedTplDir -Force
        Remove-Item $tpzZip, $extractDir -Recurse -Force
        return @{ UseSystemAppData = $false; TemplateSource = $tpzUrl; StagedDir = $isolatedTplDir }
    }

    throw "Export templates for '$RequiredGodotPrefix' ($requiredFile) not found in '$defaultUserTplDir'. Install via Godot Editor, pass -TemplateDir, or pass -DownloadTemplates."
}

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
if (-not $OutDir) {
    $OutDir = Join-Path $RepoRoot "build\releases"
}

$GodotPath = Resolve-GodotBinary -ExplicitPath $GodotBin
$GodotVersionOutput = (& $GodotPath --version | Out-String).Trim()
Write-Host "[Godot] Binary : $GodotPath"
Write-Host "[Godot] Version: $GodotVersionOutput"

if ($GodotVersionOutput -notmatch "^4\.7\.2\.stable\.official") {
    throw "Expected Godot 4.7.2.stable.official (Standard GDScript), got '$GodotVersionOutput'."
}
if ($GodotVersionOutput -match "mono") {
    throw "Mono/.NET build detected ('$GodotVersionOutput'). Use Standard Godot 4.7.2-stable for GDScript release builds."
}

# Git metadata
$GitCommit = (git -C $RepoRoot rev-parse HEAD).Trim()
$GitShort = (git -C $RepoRoot rev-parse --short=7 HEAD).Trim()
$GitBranch = (git -C $RepoRoot rev-parse --abbrev-ref HEAD).Trim()
$GitPorcelain = (git -C $RepoRoot status --porcelain)
$IsDirty = [bool]($GitPorcelain -and $GitPorcelain.Trim().Length -gt 0)

if ($IsDirty -and ($Channel -eq "release") -and (-not $AllowDirty)) {
    throw "Working tree is dirty. Release builds require a clean committed tree (or pass -AllowDirty for local testing)."
}
if ($IsDirty) {
    Write-Warning "Git working tree has uncommitted changes; manifest will mark git_dirty = true."
}

$BuildName = "pips-desk-railway-$Version-$Channel-$GitShort-win64"
$BuildRoot = Join-Path $RepoRoot "build"
$StageRoot = Join-Path $BuildRoot "stage\$BuildName"
$PayloadDir = Join-Path $StageRoot "pips-desk-railway"
$IsolatedAppData = Join-Path $BuildRoot ".godot-appdata"

if (Test-Path $StageRoot) {
    $resolvedStage = (Resolve-Path -LiteralPath $StageRoot).Path
    $stageParent = (Resolve-Path -LiteralPath (Join-Path $BuildRoot "stage")).Path
    $stageInfo = Get-Item -LiteralPath $resolvedStage
    if ((Split-Path -Parent $resolvedStage) -ne $stageParent -or $stageInfo.Attributes.HasFlag([IO.FileAttributes]::ReparsePoint)) {
        throw "Unexpected staging directory: $resolvedStage"
    }
    Remove-Item -LiteralPath $resolvedStage -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $PayloadDir | Out-Null
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$tplResult = Ensure-ExportTemplates -ExplicitTemplateDir $TemplateDir -StagingAppData $IsolatedAppData -ExportMode $Mode -AllowDownload:$DownloadTemplates

$ExeName = "pips-desk-railway.exe"
$ExePath = Join-Path $PayloadDir $ExeName
$PckPath = Join-Path $PayloadDir "pips-desk-railway.pck"
$OverlaySourceDll = Join-Path $RepoRoot "addons\pip_station\pip_layer.dll"
$OverlayDll = Join-Path $PayloadDir "pip_layer.dll"
$RelExportPath = "build/stage/$BuildName/pips-desk-railway/$ExeName"

if (-not (Test-Path -LiteralPath $OverlaySourceDll -PathType Leaf)) {
    throw "Build the x64 station GDExtension (pip_layer.dll) before exporting."
}

# Load the overlay GDExtension at startup on the first headless export.
$cache = Join-Path $RepoRoot ".godot"
$extensionList = Join-Path $cache "extension_list.cfg"
$stationExtension = "res://addons/pip_station/pip_layer.gdextension"
$extensions = @()
if (Test-Path -LiteralPath $extensionList) {
    $extensions = @([IO.File]::ReadAllLines($extensionList))
}
if ($extensions -notcontains $stationExtension) {
    [IO.Directory]::CreateDirectory($cache) | Out-Null
    [IO.File]::WriteAllLines($extensionList, [string[]]($extensions + $stationExtension))
}

$exportFlag = if ($Mode -eq "debug") { "--export-debug" } else { "--export-release" }

$prevAppData = $env:APPDATA
try {
    if (-not $tplResult.UseSystemAppData) {
        $env:APPDATA = $IsolatedAppData
    }
    Write-Host "[Export] Running: $GodotPath --headless --path `"$RepoRoot`" $exportFlag `"$Preset`" `"$RelExportPath`""
    & $GodotPath --headless --path $RepoRoot $exportFlag $Preset $RelExportPath
    if ($LASTEXITCODE -ne 0) {
        throw "Godot export failed with exit code $LASTEXITCODE."
    }
}
finally {
    $env:APPDATA = $prevAppData
}

if (-not (Test-Path $ExePath -PathType Leaf)) {
    throw "Export succeeded but executable not found at $ExePath"
}
if (-not (Test-Path $PckPath -PathType Leaf)) {
    throw "Export succeeded but PCK file not found at $PckPath"
}
if (-not (Test-Path -LiteralPath $OverlayDll -PathType Leaf)) {
    throw "Export succeeded but the overlay DLL is missing at $OverlayDll"
}

if (-not ("Pips.PEManifest" -as [type])) {
    $manifestSource = Join-Path $PSScriptRoot "PEManifest.cs"
    if ($PSVersionTable.PSEdition -eq "Desktop") {
        Add-Type -Path $manifestSource -ReferencedAssemblies "System.Xml.dll"
    } else {
        Add-Type -Path $manifestSource
    }
}
[Pips.PEManifest]::SetPerMonitorV2($ExePath)
Write-Host "[Export] Read back PerMonitorV2 from the Windows executable."
Copy-Item -LiteralPath (Join-Path $RepoRoot "licenses") -Destination $PayloadDir -Recurse

if ($SmokeTest) {
    Write-Host "[SmokeTest] Launching $ExeName --headless --quit-after 3 ..."
    $smokeLog = Join-Path $StageRoot "smoke.log"
    $proc = Start-Process -FilePath $ExePath -ArgumentList "--headless", "--quit-after", "3", "--log-file", ('"' + $smokeLog + '"'), "--", "--check-overlay-extension" -Wait -PassThru -WindowStyle Hidden
    if ($proc.ExitCode -ne 0) {
        throw "Smoke test failed with exit code $($proc.ExitCode)."
    }
    if (-not (Test-Path -LiteralPath $smokeLog) -or -not (Select-String -LiteralPath $smokeLog -SimpleMatch "Overlay extension verified." -Quiet)) {
        throw "Smoke test did not reach the overlay scene."
    }
    Write-Host "[SmokeTest] Passed (exit code 0, overlay extension verified)."
}

# Generate README-RUN.txt
$readmeContent = @"
Pip's Desk Railway ($Version-$Channel, commit $GitShort)
============================================================
Target: Windows 11 x64 (Direct ZIP)
Build Mode: $Mode
Godot Version: $GodotVersionOutput

HOW TO RUN
----------
1. Extract the entire 'pips-desk-railway' folder (keep .exe, .pck and pip_layer.dll together).
2. Double-click 'pips-desk-railway.exe'.

HOW TO EXIT
-----------
- Right-click the Pip's Desk Railway tray icon -> Quit Game.

FILES
-----
- pips-desk-railway.exe : Application executable
- pips-desk-railway.pck : Packed game assets and scripts
- pip_layer.dll        : Windows overlay extension
- BUILD_MANIFEST.json   : Exact commit, Godot version, build timestamp, and file SHA-256 hashes
"@
Set-Content -Path (Join-Path $PayloadDir "README-RUN.txt") -Value $readmeContent -Encoding UTF8

# Compute artifact hashes for manifest
$exeHash = (Get-FileHash -Path $ExePath -Algorithm SHA256).Hash.ToLowerInvariant()
$pckHash = (Get-FileHash -Path $PckPath -Algorithm SHA256).Hash.ToLowerInvariant()
$dllHash = (Get-FileHash -LiteralPath $OverlayDll -Algorithm SHA256).Hash.ToLowerInvariant()
$readmeHash = (Get-FileHash -Path (Join-Path $PayloadDir "README-RUN.txt") -Algorithm SHA256).Hash.ToLowerInvariant()

$manifest = [ordered]@{
    name             = "Pip's Desk Railway"
    slug             = "pips-desk-railway"
    version          = $Version
    channel          = $Channel
    export_mode      = $Mode
    preset           = $Preset
    target           = "win64"
    git_commit       = $GitCommit
    git_short_commit = $GitShort
    git_branch       = $GitBranch
    git_dirty        = $IsDirty
    godot_version    = $GodotVersionOutput
    built_at_utc     = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
    files            = @(
        [ordered]@{ name = $ExeName; size_bytes = (Get-Item $ExePath).Length; sha256 = $exeHash },
        [ordered]@{ name = "pips-desk-railway.pck"; size_bytes = (Get-Item $PckPath).Length; sha256 = $pckHash },
        [ordered]@{ name = "pip_layer.dll"; size_bytes = (Get-Item $OverlayDll).Length; sha256 = $dllHash },
        [ordered]@{ name = "README-RUN.txt"; size_bytes = (Get-Item (Join-Path $PayloadDir "README-RUN.txt")).Length; sha256 = $readmeHash }
    )
}
$manifestJson = $manifest | ConvertTo-Json -Depth 5
Set-Content -Path (Join-Path $PayloadDir "BUILD_MANIFEST.json") -Value $manifestJson -Encoding UTF8

# Package ZIP
$ZipFileName = "$BuildName.zip"
$ZipPath = Join-Path $OutDir $ZipFileName
if (Test-Path $ZipPath) {
    Remove-Item $ZipPath -Force
}

Write-Host "[Zip] Creating $ZipPath ..."
Compress-Archive -Path $PayloadDir -DestinationPath $ZipPath -CompressionLevel Optimal -Force

$ZipSha256 = (Get-FileHash -Path $ZipPath -Algorithm SHA256).Hash.ToLowerInvariant()
$ShaFilePath = "$ZipPath.sha256"
Set-Content -Path $ShaFilePath -Value "$ZipSha256  $ZipFileName" -Encoding ASCII

Write-Host ""
Write-Host "=== BUILD COMPLETE ==="
Write-Host "ZIP    : $ZipPath"
Write-Host "SHA256 : $ZipSha256 ($ShaFilePath)"
Write-Host "Commit : $GitShort (dirty=$IsDirty)"
