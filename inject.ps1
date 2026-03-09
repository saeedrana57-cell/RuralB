$jsContent = Get-Content -Path "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\data.js" -Raw
$htmlContent = Get-Content -Path "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\index.html" -Raw
$htmlContent = $htmlContent -replace '<script src="data.js"></script>', "<script>$jsContent</script>"
[System.IO.File]::WriteAllText("C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\index.html", $htmlContent, [System.Text.Encoding]::UTF8)
