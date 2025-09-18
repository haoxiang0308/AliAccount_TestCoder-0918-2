# PowerShell script to get current user information
# Note: This script is designed to run in a Linux environment using PowerShell Core.

# Get the current username
$username = $env:USER

# Get detailed user information using the 'id' command
$userInfo = id

# Output the information
Write-Output "Current Username: $username"
Write-Output "User Information:"
Write-Output $userInfo