# -----------------------------------------------------------------------------
# SCRIPT DE RENOMMAGE D'IMAGES (VERSION FINALE - IGNORER L'EXTENSION EXISTANTE)
# Renomme TOUS les fichiers trouvés dans le dossier 'images' en 
# photo_1.jpeg, photo_2.jpeg, etc., en s'assurant qu'ils aient l'extension .jpeg.
# -----------------------------------------------------------------------------

$i = 1
# Récupère tous les fichiers dans le dossier 'images' (sans filtre)
Get-ChildItem -Path "images" -File | ForEach-Object { 
    # Force le nouveau nom et l'extension .jpeg sur le fichier
    $newName = "photo_$i.jpeg"
    Rename-Item -Path $_.FullName -NewName $newName
    Write-Host "Renommage de fichier inconnu -> $newName"
    $i++ 
}

Write-Host "---------------------------------------------------------"
Write-Host "Renommage des images terminé. Total: $($i - 1) fichiers renommés."
