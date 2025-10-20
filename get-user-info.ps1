# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$userInfo = @{
    Username = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserPrincipalName = $env:USERDNSDOMAIN
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    Date = Get-Date
}

# Convert user info to string
$userInfoString = @"
Current User Information:
Username: $($userInfo.Username)
Domain: $($userInfo.UserDomain)
Computer Name: $($userInfo.ComputerName)
User Principal Name: $($userInfo.UserPrincipalName)
Home Directory: $($userInfo.HomeDirectory)
User Profile: $($userInfo.UserProfile)
Date: $($userInfo.Date)
"@

# Generate random filename
$randomFileName = "user_info_" + (Get-Random -Maximum 99999) + ".ps1"

# Save the information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information saved to: $randomFileName"
Write-Host $userInfoString