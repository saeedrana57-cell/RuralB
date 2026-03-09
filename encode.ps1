$bytes = [System.IO.File]::ReadAllBytes('C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\13. 08-12-2025_AMI.xlsx')
$b64 = [System.Convert]::ToBase64String($bytes)
$jsContent = "window.AMI_B64 = '$b64';"
Set-Content -Path 'C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\data.js' -Value $jsContent -Encoding UTF8
