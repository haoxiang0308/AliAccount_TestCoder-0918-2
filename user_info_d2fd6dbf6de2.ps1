# PowerShell脚本：获取当前用户信息
# 获取当前用户名
$username = $env:USERNAME
if (-not $username) {
    $username = $env:USER
}

# 获取当前用户域（如果适用）
$domain = $env:USERDOMAIN

# 获取用户主目录
$homeDir = $env:USERPROFILE
if (-not $homeDir) {
    $homeDir = $env:HOME
}

# 获取当前用户的所有信息
$userInfo = Get-LocalUser -Name $username -ErrorAction SilentlyContinue

Write-Host "当前用户信息：" -ForegroundColor Green
Write-Host "用户名: $username"
Write-Host "用户域: $domain"
Write-Host "主目录: $homeDir"

if ($userInfo) {
    Write-Host "全名: $($userInfo.FullName)"
    Write-Host "描述: $($userInfo.Description)"
    Write-Host "启用状态: $($userInfo.Enabled)"
    Write-Host "密码最后设置时间: $($userInfo.PasswordLastSet)"
    Write-Host "上次登录时间: $($userInfo.LastLogon)"
}

# 获取当前用户的所有组
$groups = Get-LocalGroup | Where-Object { 
    Get-LocalGroupMember -Group $_.Name -ErrorAction SilentlyContinue | 
    Where-Object { $_.Name -like "*$username*" } 
}

Write-Host "`n所属组:" -ForegroundColor Green
foreach ($group in $groups) {
    Write-Host "  - $($group.Name)"
}