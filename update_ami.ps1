$bytes = [System.IO.File]::ReadAllBytes('C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\14.12-12-2025_AMI.xlsx')
$b64 = [System.Convert]::ToBase64String($bytes, [System.Base64FormattingOptions]::None)

$jsContent = "window.AMI_B64_ARRAY = [`n'$b64'`n];`n"
$jsPath = "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\excel_data.js"

[System.IO.File]::WriteAllText($jsPath, $jsContent, [System.Text.Encoding]::UTF8)

Write-Host "Data encoded and saved to excel_data.js successfully!"
