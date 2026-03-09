$indexPath = "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\index.html"
$picPath = "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\PIC"

$htmlContent = Get-Content -Path $indexPath -Raw
$images = Get-ChildItem -Path $picPath -File | Where-Object { $_.Extension -match "\.(jpg|jpeg|png|gif)$" }

$galleryHtml = "`n"
foreach ($img in $images) {
    # NOT escaping to see if the browser handles it better locally
    $rawName = $img.Name
    $galleryHtml += "                    <div class=`"gallery-img-box`">`n"
    $galleryHtml += "                        <img src=`"PIC/$rawName`" alt=`"Gallery Image`">`n"
    $galleryHtml += "                    </div>`n"
}

$galleryHtml = $galleryHtml + $galleryHtml

# Create a regex to replace content inside <div class="slider-track" id="galleryTrack"> ... </div>
# The inner content is everything between id="galleryTrack"> and the FIRST </div> *that belongs to the wrapper*.
# Previously we had issues. Let's make it simpler.
$pattern = '(?s)(<div class="slider-track" id="galleryTrack">).*?(</div>\s*</div>)'

if ($htmlContent -match $pattern) {
    # </div>\s*</div> closes slider-track and then slider-wrapper.
    $newContent = $htmlContent -replace $pattern, "`$1$galleryHtml    </div>`n</div>"
    [System.IO.File]::WriteAllText($indexPath, $newContent, [System.Text.Encoding]::UTF8)
    Write-Host "Gallery injected successfully."
} else {
    Write-Host "Could not find gallery track pattern in index.html"
}
