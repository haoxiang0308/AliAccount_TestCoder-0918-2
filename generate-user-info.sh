#!/bin/bash

# Bash script to simulate PowerShell functionality
# Generates a random-named .ps1 file with user information

# Function to generate random filename
generate_random_filename() {
    local random_string=$(cat /dev/urandom | tr -dc 'A-Za-z0-9' | fold -w 8 | head -n 1)
    echo "UserInfo_${random_string}.ps1"
}

# Get current user information (simulating PowerShell's $env:USERNAME and other variables)
USERNAME=$(whoami)
USERDOMAIN="LinuxHost"  # Placeholder since Linux doesn't have domains like Windows
USERPROFILE="/home/$USERNAME"  # Typical Linux home directory
HOSTNAME=$(hostname)
CURRENT_DATE=$(date)

# Create user info content similar to what the PowerShell script would generate
cat << 'EOF' > "$(generate_random_filename)"
# Current User Information - Generated on $(date)
# 获取当前用户信息

# Basic user information
# Note: This is simulated user info since the script is generated on a Linux system
Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "Username: $env:USERNAME"
Write-Host "User Type: Linux User"
Write-Host "Authentication Type: Linux Authentication"
Write-Host "Is Authenticated: True"

# Alternative method using environment variables
Write-Host "`nAlternative method using environment variables:" -ForegroundColor Green
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "User Profile: $env:USERPROFILE"

# Get additional user information using Get-LocalUser (if available)
try {
    $localUser = Get-LocalUser -Name $env:USERNAME -ErrorAction Stop
    Write-Host "`nDetailed Local User Information:" -ForegroundColor Green
    Write-Host "Name: $($localUser.Name)"
    Write-Host "Full Name: $($localUser.FullName)"
    Write-Host "Enabled: $($localUser.Enabled)"
    Write-Host "Password Last Set: $($localUser.PasswordLastSet)"
    Write-Host "Last Logon: $($localUser.LastLogon)"
} 
catch {
    Write-Host "`nCould not retrieve detailed local user information." -ForegroundColor Yellow
}

# Export basic user info to a variable
$userInfo = @{
    Username = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    UserPrincipalName = "$env:USERDOMAIN\$env:USERNAME"
    IsAuthenticated = $true
    UserProfilePath = $env:USERPROFILE
}

# Output user info object
Write-Host "`nUser Info Object:" -ForegroundColor Green
$userInfo
EOF

# Get the actual filename that was created
NEW_FILE=$(ls -t UserInfo_*.ps1 | head -n 1)
echo "User information saved to: $NEW_FILE"