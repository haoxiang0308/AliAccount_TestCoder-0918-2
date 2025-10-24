# Get current user information
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "Username: $($currentUser.Name)"
Write-Host "User Type: $($currentUser.User)"
Write-Host "Is Administrator: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"
Write-Host "Authentication Type: $($currentUser.AuthenticationType)"
Write-Host "Is Authenticated: $($currentUser.IsAuthenticated)"

# Additional user details
$userDetails = Get-WmiObject -Class Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME}
if ($userDetails) {
    Write-Host "Full Name: $($userDetails.FullName)"
    Write-Host "Caption: $($userDetails.Caption)"
    Write-Host "Account Type: $($userDetails.AccountType)"
}

# Display environment variables related to user
Write-Host "`nEnvironment Variables:" -ForegroundColor Green
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "Home Directory: $env:USERPROFILE"
