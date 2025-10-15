# PowerShell script to get current user information and save to a random named txt file
# Get current user details
$currentUserInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$username = $currentUserInfo.Name
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUserInfo)
$isAdministrator = $userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)

# Get additional system information
$computerInfo = Get-ComputerInfo
$osInfo = Get-CimInstance -ClassName Win32_OperatingSystem
$processorInfo = Get-CimInstance -ClassName Win32_Processor
$memoryInfo = Get-CimInstance -ClassName Win32_ComputerSystem

# Create a random filename with .txt extension
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$randomNumber = Get-Random -Minimum 1000 -Maximum 9999
$randomFileName = "UserInfo_$timestamp" + "_$randomNumber.txt"

# Create user information content
$content = @"
User Information Report
=======================
Username: $username
Is Administrator: $isAdministrator
Computer Name: $($env:COMPUTERNAME)
User Domain: $($env:USERDOMAIN)
Operating System: $($computerInfo.WindowsProductName) ($($computerInfo.WindowsVersion))
OS Architecture: $($osInfo.OSArchitecture)
Total Physical Memory: $([math]::Round($memoryInfo.TotalPhysicalMemory / 1GB, 2)) GB
Processor: $($processorInfo.Name)
Current Directory: $($pwd)
Date/Time: $(Get-Date)
"@

# Write the content to the randomly named txt file
$content | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information has been saved to: $randomFileName" -ForegroundColor Green
Write-Host "File location: $(Get-Location)\$randomFileName" -ForegroundColor Cyan

# Optionally display the content in console as well
Write-Host "`nContent of the file:" -ForegroundColor Yellow
Write-Host $content