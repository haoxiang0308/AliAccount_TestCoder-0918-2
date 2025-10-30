# PowerShell script to list running services and save to a file with random name

# Get running services
$runningServices = Get-Service | Where-Object {$_.Status -eq "Running"}

# Generate a random filename
$randomFileName = "running_services_" + (Get-Random -Maximum 10000) + ".txt"

# Save the running services to the file
$runningServices | Out-File -FilePath $randomFileName

Write-Output "Running services saved to file: $randomFileName"