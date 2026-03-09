$indexPath = "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\index.html"
$picPath = "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\PIC"

$htmlContent = Get-Content -Path $indexPath -Raw
$images = Get-ChildItem -Path $picPath -File | Where-Object { $_.Extension -match "\.(jpg|jpeg|png|gif)$" }

$galleryHtml = "`n"
foreach ($img in $images) {
    # Encode spaces and other special chars for safe URLs
    $encodedName = [uri]::EscapeDataString($img.Name)
    $galleryHtml += "                    <div class=`"gallery-img-box`">`n"
    $galleryHtml += "                        <img src=`"PIC/$encodedName`" alt=`"Gallery Image`">`n"
    $galleryHtml += "                    </div>`n"
}

# Add it twice to make it scroll smoothly in an infinite loop
$galleryHtml = $galleryHtml + $galleryHtml

# Create a regex to replace content inside <div class="slider-track" id="galleryTrack">
$pattern = '(?s)(<div class="slider-track" id="galleryTrack">).*?(</div>)'

if ($htmlContent -match $pattern) {
    $newContent = $htmlContent -replace $pattern, "`$1$galleryHtml`$2"
    # Use standard UTF8 without BOM so browsers parse HTML cleanly
    [System.IO.File]::WriteAllText($indexPath, $newContent, [System.Text.Encoding]::UTF8)
    Write-Host "Gallery injected successfully."
} else {
    Write-Host "Could not find gallery track in index.html"
}
