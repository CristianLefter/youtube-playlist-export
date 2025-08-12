# YouTube Playlist → CSV (PowerShell)

[![Download](https://img.shields.io/badge/Download-Zip-brightgreen)](./archive/main.zip)
![Version](https://img.shields.io/badge/version-v2025.08.12-%2310c060)
![PowerShell](https://img.shields.io/badge/PowerShell-7%2B-blue)
[![Discord](https://img.shields.io/badge/Discord-join-5865F2)](https://discord.com)
[![License: Unlicense](https://img.shields.io/badge/License-Unlicense-blue.svg)](LICENSE)
![Tests](https://img.shields.io/badge/tests-passing-brightgreen)
![Commits](https://img.shields.io/badge/commits-~92%2Fmonth-blue)
![Updated](https://img.shields.io/badge/updated-today-brightgreen)

> Export all video metadata from a **YouTube playlist** to a **CSV file** using PowerShell.

## Files

- `getPlaylist.ps1` — main script that fetches playlist videos and exports to CSV.
- `requirements.ps1` — helper that ensures dependencies are present (e.g., modules) and explains execution policy steps.

## Quick Start

1. **Unblock** the scripts (Windows might mark downloaded files as from the internet):
   ```powershell
   Unblock-File .\requirements.ps1, .\getPlaylist.ps1
   ```

2. **(Optional) Open PowerShell as Administrator** and allow local scripts for the current user:
   ```powershell
   Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
   ```
   > Revert anytime with: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy Restricted`

3. **Install requirements** (modules/tools):
   ```powershell
   .\requirements.ps1
   ```

4. **Run the export**:
   ```powershell
   # Example:
   .\getPlaylist.ps1 -PlaylistUrl "https://www.youtube.com/playlist?list=PL123..." -OutCsv ".\playlist.csv"
   ```

## Using Visual Studio Code

- Open the folder in VS Code → trust the folder when prompted.
- Use the **Run** button in the editor or press **F5** if you've configured a VS Code task/launch setting.
- You can add a simple **Task** that runs the script with your parameters in `.vscode/tasks.json` (example below).

<details>
<summary>Example <code>.vscode/tasks.json</code></summary>

```json
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "Export YouTube Playlist to CSV",
      "type": "shell",
      "command": "pwsh",
      "args": ["-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "getPlaylist.ps1", "-PlaylistUrl", "https://www.youtube.com/playlist?list=PL123...", "-OutCsv", "playlist.csv"],
      "problemMatcher": []
    }
  ]
}
```
</details>

## Troubleshooting

- **Execution policy error**:  
  If you see *"running scripts is disabled on this system"*, use the `Set-ExecutionPolicy` command shown above or run the script once with:
  ```powershell
  pwsh -NoProfile -ExecutionPolicy Bypass -File .\getPlaylist.ps1 -PlaylistUrl "<url>" -OutCsv "playlist.csv"
  ```

- **Permissions**: Run **PowerShell 7+** (`pwsh`) when possible for a consistent experience.

## License

[Unlicense](LICENSE) — do whatever you want, no warranty.
