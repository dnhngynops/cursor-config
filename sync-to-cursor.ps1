# Deploy cursor-config to Cursor's expected locations (run after clone/pull)
$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

$cursorDir = Join-Path $env:USERPROFILE ".cursor"
$appDataUser = Join-Path $env:APPDATA "Cursor\User"

# Ensure directories exist
New-Item -ItemType Directory -Force -Path $cursorDir | Out-Null
New-Item -ItemType Directory -Force -Path $appDataUser | Out-Null

# Copy skills
$skillsSrc = Join-Path $scriptDir "skills-cursor"
$skillsDst = Join-Path $cursorDir "skills-cursor"
if (Test-Path $skillsSrc) {
    Remove-Item $skillsDst -Recurse -Force -ErrorAction SilentlyContinue
    Copy-Item $skillsSrc $skillsDst -Recurse -Force
    Write-Host "Copied skills-cursor to $skillsDst"
}

# Copy User settings
foreach ($file in @("settings.json", "keybindings.json")) {
    $src = Join-Path $scriptDir "User" $file
    $dst = Join-Path $appDataUser $file
    if (Test-Path $src) {
        Copy-Item $src $dst -Force
        Write-Host "Copied User\$file to $dst"
    }
}

Write-Host "`nSync complete. Restart Cursor if it was open."
