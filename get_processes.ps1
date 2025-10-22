# PowerShell script to get list of processes and save to a file with random name

# Generate a random file name
$randomFileName = "processes_" + (Get-Random -Maximum 99999) + ".txt"

# Get the list of processes and save to the file
Get-Process | Out-File -FilePath $randomFileName

Write-Output "Process list saved to $randomFileName"