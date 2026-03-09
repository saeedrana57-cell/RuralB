$sourcePath = "C:\Users\dell\Desktop\Rana Saeed Nasir\PIC"
$destPath = "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\PIC"
$jsPath = "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\pic_data.js"

if (-not (Test-Path $destPath)) {
    New-Item -ItemType Directory -Force -Path $destPath
}

Copy-Item -Path "$sourcePath\*" -Destination $destPath -Recurse -Force

$files = Get-ChildItem -Path $destPath -File | Where-Object { $_.Extension -match "\.(jpg|jpeg|png|gif)$" }
$fileNames = $files | ForEach-Object { "$($_.Name)" }
$jsonArray = ($fileNames | ConvertTo-Json -Compress)

$jsContent = "window.PIC_FILES = $jsonArray;"
Set-Content -Path $jsPath -Value $jsContent -Encoding UTF8

Write-Host "Images copied and pic_data.js generated."
