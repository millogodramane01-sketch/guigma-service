# -----------------------------------------------------------------------------
# SCRIPT DE RENOMMAGE DE VIDÉOS
# Renomme tous les fichiers .mp4 trouvés dans le dossier 'videos'
# en video_1.mp4, video_2.mp4, etc.
# -----------------------------------------------------------------------------
$i = 1
# Recherche tous les fichiers avec l'extension .mp4
Get-ChildItem -Path "videos" -Filter "*.mp4" | ForEach-Object { 
    $newName = "video_$i.mp4"
    Rename-Item -Path $_.FullName -NewName $newName
    Write-Host "Renommage de $($_.Name) -> $newName"
    $i++ 
}
Write-Host "---------------------------------------------------------"
Write-Host "Renommage des vidéos terminé. Total: $($i - 1) fichiers renommés."
