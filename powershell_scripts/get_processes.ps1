# PowerShell script to get a list of processes and save to a file with a random name
$processes = Get-Process
$randomFileName = "processes_" + (Get-Random) + ".csv"
$processes | Export-Csv -Path $randomFileName -NoTypeInformation
Write-Host "Process list saved to $randomFileName"