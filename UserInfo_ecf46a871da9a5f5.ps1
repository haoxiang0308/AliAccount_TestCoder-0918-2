# 生成于 Tue Oct 21 14:26:49 UTC 2025
$UserInfo = @{
    Name = "root"
    UID = "0"
    GID = "0"
    HomeDirectory = "/root"
    Shell = "/bin/bash"
}

Write-Host "用户信息："
Write-Host "用户名: $UserInfo.Name"
Write-Host "UID: $UserInfo.UID"
Write-Host "GID: $UserInfo.GID"
Write-Host "Home目录: $UserInfo.HomeDirectory"
Write-Host "Shell: $UserInfo.Shell"
