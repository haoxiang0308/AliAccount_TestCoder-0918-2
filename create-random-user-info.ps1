# PowerShell script to generate a random-named file with current user information
# 生成包含当前用户信息的随机命名文件

# Function to generate random filename
function Generate-RandomFileName {
    $randomString = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object {[char]$_})
    return "UserInfo_$randomString.ps1"
}

# Get the current user
$currentUserInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()

# Create user info content
$userInfoContent = @"
# Current User Information - Generated on $(Get-Date)
# 获取当前用户信息

# Basic user information
`$currentUserInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()

Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "Username: `$(`$currentUserInfo.Name)"
Write-Host "User Type: `$(`$currentUserInfo.User)"
Write-Host "Authentication Type: `$(`$currentUserInfo.AuthenticationType)"
Write-Host "Is Authenticated: `$(`$currentUserInfo.IsAuthenticated)"

# Alternative method using environment variables
Write-Host "`nAlternative method using environment variables:" -ForegroundColor Green
Write-Host "Username: `$env:USERNAME"
Write-Host "User Domain: `$env:USERDOMAIN"
Write-Host "User Profile: `$env:USERPROFILE"

# Get additional user information using Get-LocalUser (if available)
try {
    `$localUser = Get-LocalUser -Name `$env:USERNAME -ErrorAction Stop
    Write-Host "`nDetailed Local User Information:" -ForegroundColor Green
    Write-Host "Name: `$(`$localUser.Name)"
    Write-Host "Full Name: `$(`$localUser.FullName)"
    Write-Host "Enabled: `$(`$localUser.Enabled)"
    Write-Host "Password Last Set: `$(`$localUser.PasswordLastSet)"
    Write-Host "Last Logon: `$(`$localUser.LastLogon)"
} 
catch {
    Write-Host "`nCould not retrieve detailed local user information." -ForegroundColor Yellow
}

# Export basic user info to a variable
`$userInfo = @{
    Username = `$env:USERNAME
    UserDomain = `$env:USERDOMAIN
    UserPrincipalName = `$currentUserInfo.Name
    IsAuthenticated = `$currentUserInfo.IsAuthenticated
    UserProfilePath = `$env:USERPROFILE
}

# Output user info object
Write-Host "`nUser Info Object:" -ForegroundColor Green
`$userInfo
"@

# Generate random filename
$randomFileName = Generate-RandomFileName

# Save the content to the random-named file
$userInfoContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information saved to: $randomFileName" -ForegroundColor Green