$excelFolder = "c:\Users\dell\Desktop\Rana Saeed Nasir\Rural\2026"
$excelFiles = Get-ChildItem -Path $excelFolder -Filter "*.xlsx"

$jsContent = "window.AMI_B64_ARRAY = [`n"
$first = $true

foreach ($file in $excelFiles) {
    Write-Host "Processing $($file.Name)..."
    $bytes = [System.IO.File]::ReadAllBytes($file.FullName)
    $b64 = [System.Convert]::ToBase64String($bytes, [System.Base64FormattingOptions]::None)
    
    if (-not $first) {
        $jsContent += ",`n"
    }
    $jsContent += "'$b64'"
    $first = $false
}
$jsContent += "`n];`n"

$jsPath = "c:\Users\dell\Desktop\Rana Saeed Nasir\Rural\excel_data.js"
[System.IO.File]::WriteAllText($jsPath, $jsContent, [System.Text.Encoding]::UTF8)

Write-Host "Data encoded and saved to excel_data.js successfully!"
