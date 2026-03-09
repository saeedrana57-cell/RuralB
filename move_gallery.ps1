$lines = Get-Content -Path "c:\Users\dell\Desktop\Rana Saeed Nasir\Rural\index.html"
$startIndex = -1
$endIndex = -1
$insertIndex = -1

for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match "<!-- Beautiful Picture Gallery -->") {
        $startIndex = $i
    }
    if ($lines[$i] -match "<!-- Union Officials Modal -->") {
        $endIndex = $i - 1
        while ($lines[$endIndex].Trim() -eq "") {
            $endIndex--
        }
    }
    if ($lines[$i] -match "<!-- Main Content Sections -->") {
        $insertIndex = $i
    }
}

if ($startIndex -ge 0 -and $endIndex -gt $startIndex -and $insertIndex -ge 0) {
    Write-Host "Start: $startIndex, End: $endIndex, Insert: $insertIndex"
    $galleryLines = $lines[$startIndex..$endIndex]
    
    $newLines = @()
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($i -eq $insertIndex) {
            $newLines += $galleryLines
            $newLines += ""
            $newLines += ""
        }
        
        if ($i -ge $startIndex -and $i -le $endIndex) {
            continue
        }
        
        $newLines += $lines[$i]
    }
    
    $newLines | Set-Content -Path "c:\Users\dell\Desktop\Rana Saeed Nasir\Rural\index.html" -Encoding UTF8
    Write-Host "Successfully moved gallery!"
} else {
    Write-Host "Failed to find indices. Start: $startIndex, End: $endIndex, Insert: $insertIndex"
}
