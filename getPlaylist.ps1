# Define your playlist URL
$playlistUrl = "https://www.youtube.com/playlist?list=ReplaceWithPlaylistID"

# Define output CSV path
$outputCsv = "youtube_playlist_export.csv"

# Define path to yt-dlp
$ytDlpPath = "$env:USERPROFILE\yt-dlp.exe"

# Run yt-dlp and export to JSON
$jsonOutput = & $ytDlpPath --flat-playlist --dump-json $playlistUrl | ConvertFrom-Json

# Create an array to hold video info
$videoList = @()

# Loop through each video in the playlist
foreach ($video in $jsonOutput) {
    $videoInfo = [PSCustomObject]@{
        Title   = $video.title
        VideoID = $video.id
        URL     = "https://www.youtube.com/watch?v=$($video.id)"
    }
    $videoList += $videoInfo
}

# Export to CSV
$videoList | Export-Csv -Path $outputCsv -NoTypeInformation -Encoding UTF8

Write-Host "✅ Export complete! CSV saved to: $outputCsv"
