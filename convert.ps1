$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$excel.DisplayAlerts = $false
$wb = $excel.Workbooks.Open("C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\13. 08-12-2025_AMI.xlsx")
$wb.SaveAs("C:\Users\dell\Desktop\Rana Saeed Nasir\Rural\data.csv", 6)
$wb.Close($false)
$excel.Quit()
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($excel) | Out-Null
