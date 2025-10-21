# 获取当前用户信息的PowerShell脚本
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userName = $currentUser.Name
$userPrincipal = [System.Security.Principal.WindowsPrincipal]::new($currentUser)
$isAdministrator = $userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)

Write-Host "当前用户信息："
Write-Host "用户名: $userName"
Write-Host "是否为管理员: $isAdministrator"

# 创建包含用户信息的随机命名的.ps1文件
$randomFileName = "UserInfo_" + [System.IO.Path]::GetRandomFileName() + ".ps1"
$randomFileName = $randomFileName.Replace(".", "_") + ".ps1"  # 确保是.ps1扩展名
$randomFileName = $randomFileName.Substring(0, $randomFileName.Length - 4)  # 移除额外的.ps1
$randomFileName = $randomFileName + ".ps1"

# 生成用户信息脚本内容
$userInfoScript = @"
# 生成于 $(Get-Date)
`$UserInfo = @{
    Name = "$userName"
    IsAdministrator = $isAdministrator
    SID = "$($currentUser.User.Value)"
}

Write-Host "用户信息："
Write-Host "用户名: `$UserInfo.Name"
Write-Host "是否为管理员: `$UserInfo.IsAdministrator"
Write-Host "SID: `$UserInfo.SID"
"@

# 保存到随机命名的文件
$userInfoScript | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName"