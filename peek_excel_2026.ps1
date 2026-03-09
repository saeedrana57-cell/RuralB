$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$excel.DisplayAlerts = $false

function Peek-Excel {
    param($Path)
    Write-Host "File: $Path"
    if (-not (Test-Path $Path)) {
        Write-Host "Not found"
        return
    }
    $wb = $excel.Workbooks.Open($Path)
    $ws = $wb.Sheets.Item(1)
    for ($i = 1; $i -le 3; $i++) {
        $row = ""
        for ($j = 1; $j -le 6; $j++) {
            $row += $ws.Cells.Item($i,$j).Text + " | "
        }
        Write-Host "Row $i : $row"
    }
    $wb.Close($false)
    Write-Host ""
}

$files = Get-ChildItem -Path "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\2026" -Filter "*.xlsx"
foreach ($f in $files) {
    Peek-Excel $f.FullName
}

$excel.Quit()
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($excel) | Out-Null
