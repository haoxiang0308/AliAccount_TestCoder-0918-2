# PowerShell script to get processes and save to a file with a random name
$randomFileName = "process_list_$((1..10000 | Get-Random)).txt"
Get-Process | Out-File -FilePath $randomFileName
Write-Host "Process list saved to $randomFileName"