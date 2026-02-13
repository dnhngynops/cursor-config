# Copy Cursor's current config back into this repo (run before commit/push)
$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

$cursorDir = Join-Path $env:USERPROFILE ".cursor"
$appDataUser = Join-Path $env:APPDATA "Cursor\User"

# Copy skills
$skillsSrc = Join-Path $cursorDir "skills-cursor"
$skillsDst = Join-Path $scriptDir "skills-cursor"
if (Test-Path $skillsSrc) {
    Remove-Item $skillsDst -Recurse -Force -ErrorAction SilentlyContinue
    Copy-Item $skillsSrc $skillsDst -Recurse -Force
    Write-Host "Copied skills-cursor from $skillsSrc"
}

# Copy User settings
foreach ($file in @("settings.json", "keybindings.json")) {
    $src = Join-Path $appDataUser $file
    $dst = Join-Path $scriptDir "User" $file
    if (Test-Path $src) {
        Copy-Item $src $dst -Force
        Write-Host "Copied User\$file from $src"
    }
}

Write-Host "`nConfig copied to repo. Run 'git add . && git commit -m \"Update config\" && git push'"
