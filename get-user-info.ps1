# PowerShell script to get current user information
# Get current user details
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CurrentTimeZone, BootUpTime
$currentUserInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$username = $currentUserInfo.Name
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUserInfo)
$isAdministrator = $userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)

# Display user information
Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "Username: $username"
Write-Host "Is Administrator: $isAdministrator"
Write-Host "Windows Product Name: $($userInfo.WindowsProductName)"
Write-Host "Windows Version: $($userInfo.WindowsVersion)"
Write-Host "Current Time Zone: $($userInfo.CurrentTimeZone)"
Write-Host "Boot Up Time: $($userInfo.BootUpTime)"

# Create a random filename
$randomName = "UserInfo_" + (Get-Date).ToString("yyyyMMdd_HHmmss") + "_" + (1000..9999 | Get-Random) + ".txt"
Write-Output "User information saved to: $randomName"

# Save user information to a randomly named file
$output = @"
Current User Information:
Username: $username
Is Administrator: $isAdministrator
Windows Product Name: $($userInfo.WindowsProductName)
Windows Version: $($userInfo.WindowsVersion)
Current Time Zone: $($userInfo.CurrentTimeZone)
Boot Up Time: $($userInfo.BootUpTime)
Timestamp: $(Get-Date)
"@

$output | Out-File -FilePath $randomName -Encoding UTF8