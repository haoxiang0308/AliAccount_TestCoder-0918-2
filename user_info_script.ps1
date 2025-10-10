# PowerShell script to get current user information
Write-Host "Getting current user information..."
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$currentUser.Name
$env:USERNAME
$env:USERDOMAIN
$env:USERPROFILE