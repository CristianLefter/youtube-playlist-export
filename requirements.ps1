Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
Invoke-WebRequest -Uri "https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe" -OutFile "$env:USERPROFILE\yt-dlp.exe"
