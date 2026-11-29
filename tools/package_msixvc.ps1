<#
.SYNOPSIS
    GDK / MSIXVC preflight check and packaging scaffold for Pip's Desk Railway (PC x64).

.DESCRIPTION
    Checks all local prerequisites required for GDK MSIXVC / MSIXVC2 packaging and
    local sideloading (makepkg.exe, wdapp.exe, GamingServices, Windows Developer Mode,
    resolved MicrosoftGame.config, and required ShellVisuals PNG icons).
    If -CheckOnly is set or prerequisites are missing, reports exact blockers without
    modifying system state or Partner Center.

.EXAMPLE
    .\tools\package_msixvc.ps1 -SourceDir .\build\stage\...\pips-desk-railway -CheckOnly
#>
[CmdletBinding()]
param(
    [string]$SourceDir = "",
    [string]$OutDir = "",
    [string]$GameConfigPath = "",
    [switch]$UseMsixvc2,
    [switch]$InstallLocal,
    [switch]$CheckOnly
)

$ErrorActionPreference = "Stop"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
if (-not $OutDir) { $OutDir = Join-Path $RepoRoot "build\msixvc" }
if (-not $GameConfigPath) { $GameConfigPath = Join-Path $RepoRoot "packaging\gdk\MicrosoftGame.config" }

$blockers = New-Object System.Collections.Generic.List[string]
$checks = New-Object System.Collections.Generic.List[string]

function Find-GdkTool {
    param([string]$ExeName)
    $cmd = Get-Command $ExeName -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }

    $searchRoots = @(
        "C:\Program Files (x86)\Microsoft GDK",
        "C:\Program Files\Microsoft GDK"
    )
    if ($env:GameDK) { $searchRoots = @($env:GameDK) + $searchRoots }

    foreach ($root in $searchRoots) {
        if (Test-Path $root) {
            $found = Get-ChildItem -Path $root -Filter $ExeName -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($found) { return $found.FullName }
        }
    }
    return $null
}

# 1. Check GDK binaries
$makepkg = Find-GdkTool -ExeName "makepkg.exe"
if ($makepkg) {
    $checks.Add("[OK] makepkg.exe: $makepkg")
} else {
    $blockers.Add("Missing Microsoft GDK (makepkg.exe not found in PATH, GameDK, or Program Files\Microsoft GDK).")
}

$wdapp = Find-GdkTool -ExeName "wdapp.exe"
if ($wdapp) {
    $checks.Add("[OK] wdapp.exe: $wdapp")
} else {
    $blockers.Add("Missing Microsoft GDK (wdapp.exe not found).")
}

# 2. Check Windows Developer Mode
$devModeVal = $null
try {
    $reg = Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock" -ErrorAction SilentlyContinue
    if ($reg -and $null -ne $reg.AllowDevelopmentWithoutDevLicense) {
        $devModeVal = $reg.AllowDevelopmentWithoutDevLicense
    }
} catch {}

if ($devModeVal -eq 1) {
    $checks.Add("[OK] Windows Developer Mode enabled (AllowDevelopmentWithoutDevLicense=1)")
} else {
    $blockers.Add("Windows Developer Mode is not enabled (HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock\AllowDevelopmentWithoutDevLicense != 1).")
}

# 3. Check Microsoft.GamingServices
$gs = Get-AppxPackage -Name "Microsoft.GamingServices" -ErrorAction SilentlyContinue
if ($gs) {
    $checks.Add("[OK] Microsoft.GamingServices installed (v$($gs.Version))")
} else {
    $blockers.Add("Microsoft.GamingServices Appx package is not installed (required by wdapp install).")
}

# 4. Check MicrosoftGame.config
if (Test-Path $GameConfigPath -PathType Leaf) {
    $cfgRaw = Get-Content $GameConfigPath -Raw
    if ($cfgRaw -match "__PARTNER_CENTER_|__PUBLISHER_") {
        $blockers.Add("MicrosoftGame.config contains unresolved Partner Center placeholders (__PARTNER_CENTER_* / __PUBLISHER_*).")
    } else {
        $checks.Add("[OK] MicrosoftGame.config resolved: $GameConfigPath")
    }
} else {
    $blockers.Add("Resolved MicrosoftGame.config not found at '$GameConfigPath' (only template exists until Partner Center Identity is supplied).")
}

# 5. Check staged game payload & ShellVisuals assets
if ($SourceDir) {
    if (-not (Test-Path (Join-Path $SourceDir "pips-desk-railway.exe"))) {
        $blockers.Add("Staged game executable not found in SourceDir '$SourceDir'.")
    } else {
        $checks.Add("[OK] Staged game executable found in $SourceDir")
    }
    foreach ($asset in @("Assets\StoreLogo.png", "Assets\Logo.png", "Assets\SmallLogo.png")) {
        $assetPath = Join-Path $SourceDir $asset
        if (-not (Test-Path $assetPath -PathType Leaf)) {
            $blockers.Add("Missing required ShellVisuals asset: $assetPath")
        }
    }
} else {
    $checks.Add("[INFO] No -SourceDir specified; skipped payload file check.")
}

Write-Host "=== GDK / MSIXVC PREFLIGHT ==="
foreach ($line in $checks) { Write-Host $line }
if ($blockers.Count -gt 0) {
    Write-Host ""
    Write-Host "BLOCKERS ($($blockers.Count)):"
    foreach ($b in $blockers) { Write-Host "  - $b" }
    if ($CheckOnly) {
        exit 2
    }
    throw "Cannot proceed with MSIXVC packaging due to $($blockers.Count) missing prerequisite(s)."
}

if ($CheckOnly) {
    Write-Host "All GDK / MSIXVC prerequisites satisfied."
    exit 0
}

# Prepare clean packaging copy (never package .pdb or foreign store files)
$pkgInput = Join-Path $RepoRoot "build\msixvc_input"
if (Test-Path $pkgInput) { Remove-Item $pkgInput -Recurse -Force }
New-Item -ItemType Directory -Force -Path $pkgInput | Out-Null
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

Copy-Item (Join-Path $SourceDir "*") $pkgInput -Recurse -Force
Copy-Item $GameConfigPath (Join-Path $pkgInput "MicrosoftGame.config") -Force
Get-ChildItem $pkgInput -Filter "*.pdb" -Recurse | Remove-Item -Force -ErrorAction SilentlyContinue

$packArgs = @("pack")
if ($UseMsixvc2) { $packArgs += "/msixvc2" }
$packArgs += @("/d", $pkgInput, "/pc", "/pd", $OutDir)

Write-Host "[GDK] Running: $makepkg $($packArgs -join ' ')"
& $makepkg @packArgs
if ($LASTEXITCODE -ne 0) {
    throw "makepkg pack failed with exit code $LASTEXITCODE."
}

$msixvcFile = Get-ChildItem $OutDir -Filter "*.msixvc" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
if (-not $msixvcFile) {
    throw "makepkg completed but no .msixvc output was found in $OutDir."
}

Write-Host "[GDK] Built package: $($msixvcFile.FullName)"
Write-Host "[GDK] Running validator..."
& $makepkg validate /p $msixvcFile.FullName
if ($LASTEXITCODE -ne 0) {
    throw "makepkg validate failed with exit code $LASTEXITCODE."
}

if ($InstallLocal) {
    Write-Host "[GDK] Installing locally via wdapp install..."
    & $wdapp install $msixvcFile.FullName
    if ($LASTEXITCODE -ne 0) {
        throw "wdapp install failed with exit code $LASTEXITCODE."
    }
}
