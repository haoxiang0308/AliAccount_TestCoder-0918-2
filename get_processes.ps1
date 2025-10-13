# PowerShell script to get process list and save to a random file
$randomFileName = "processes_v1XfQ1.txt"
Get-Process | Out-File -FilePath $randomFileName
Write-Host "Process list saved to $randomFileName"