$path = "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\index.html"
$corruptedString = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

$win1252 = [System.Text.Encoding]::GetEncoding(1252)
$originalBytes = $win1252.GetBytes($corruptedString)
$fixedString = [System.Text.Encoding]::UTF8.GetString($originalBytes)

[System.IO.File]::WriteAllText($path, $fixedString, [System.Text.Encoding]::UTF8)
Write-Output "Fixed."
