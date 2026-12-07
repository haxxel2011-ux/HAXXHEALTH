$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path "www/assets/exercises" | Out-Null
Write-Host "Downloading 800+ public-domain real-human exercise images from yuhonas/free-exercise-db..."
git clone --depth 1 https://github.com/yuhonas/free-exercise-db.git "$env:TEMP\free-exercise-db"
Copy-Item -Recurse -Force "$env:TEMP\free-exercise-db\exercises\*" "www\assets\exercises\"
Copy-Item -Force "$env:TEMP\free-exercise-db\dist\exercises.json" "www\assets\exercises\exercises.json"
Remove-Item -Recurse -Force "$env:TEMP\free-exercise-db"
Write-Host "Done! Real human exercise images saved to www\assets\exercises\"
