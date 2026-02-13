# Cursor Config Sync

Cursor IDE configuration synced across machines via GitHub.

## Contents

- **skills-cursor/** — Agent skills for Cursor
- **User/settings.json** — Editor settings
- **User/keybindings.json** — Keyboard shortcuts
- **extensions.txt** — List of extensions to install (run sync script to generate)

## Setup on a New Machine

### 1. Clone this repo

```powershell
git clone https://github.com/dnhngynops/cursor-config.git
cd cursor-config
```

### 2. Run the sync script

```powershell
.\sync-to-cursor.ps1
```

This copies files to Cursor's expected locations:
- `skills-cursor/` → `%USERPROFILE%\.cursor\skills-cursor\`
- `User/settings.json` → `%APPDATA%\Cursor\User\settings.json`
- `User/keybindings.json` → `%APPDATA%\Cursor\User\keybindings.json`

### 3. Install extensions (optional)

```powershell
Get-Content extensions.txt | ForEach-Object { cursor --install-extension $_ }
```

## Updating This Machine

After changing settings or skills in Cursor:

1. Copy changes back to this repo:
   ```powershell
   .\sync-from-cursor.ps1
   ```
2. Commit and push:
   ```powershell
   git add .
   git commit -m "Update Cursor config"
   git push
   ```

## Pulling Updates on Another Machine

```powershell
cd cursor-config
git pull
.\sync-to-cursor.ps1
```

## Cursor Paths (Windows)

| What            | Path                                      |
|-----------------|-------------------------------------------|
| Skills          | `%USERPROFILE%\.cursor\skills-cursor\`    |
| Settings        | `%APPDATA%\Cursor\User\settings.json`     |
| Keybindings     | `%APPDATA%\Cursor\User\keybindings.json`  |

## Related Repos

- **[spotCharts](https://github.com/dnhngynops/spotCharts)** — Spotify Charts automation (separate project)
