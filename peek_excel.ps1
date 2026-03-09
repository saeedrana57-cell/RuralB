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

Peek-Excel "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\14.12-12-2025_AMI.xlsx"
Peek-Excel "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\2026\1.26-1-2026.xlsx"
Peek-Excel "C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\2026\2. 27-1-2026 (Iqbal Block).xlsx"

$excel.Quit()
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($excel) | Out-Null
