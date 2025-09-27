# This is a PowerShell script to get current user info.
# It will not run in the current Linux environment.

# Get the current user's name
$currentUserName = $env:USERNAME
# Get the current user's home directory
$currentUserHome = $env:USERPROFILE

# Create a simple user info object
$userInfo = @{
    UserName = $currentUserName
    HomeDirectory = $currentUserHome
    DateTime = Get-Date
}

# Convert the object to a string representation
$userInfoString = "Current User Info:`n"
$userInfoString += "Username: $($userInfo.UserName)`n"
$userInfoString += "Home Directory: $($userInfo.HomeDirectory)`n"
$userInfoString += "Retrieved At: $($userInfo.DateTime)`n"

# Generate a random filename
$randomFileName = "user_info_$(Get-Random).ps1"

# Save the information to the random-named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User info has been saved to $randomFileName in the current directory."