# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
Write-Host "获取当前用户信息..."

# 获取当前用户名和其他系统信息
$username = $env:USER
$computername = hostname
$userdomain = $null  # 在Linux系统中通常没有用户域的概念

# 尝试使用whoami获取更多信息
try {
    $fullname = (Get-LocalUser -Name $username).FullName
    $description = (Get-LocalUser -Name $username).Description
} catch {
    # 如果Get-LocalUser不可用，则使用whoami命令
    $fullname = ""
    $description = ""
}

# 如果仍然无法获取完整信息，尝试使用Linux命令
if ([string]::IsNullOrEmpty($fullname)) {
    try {
        $userinfo = (Get-Command whoami).Path
        $fullname = whoami
    } catch {
        $fullname = $username
    }
}

# 创建包含用户信息的哈希表
$userInfo = @{
    Username = $username
    ComputerName = $computername
    UserDomain = $userdomain
    FullName = $fullname
    Description = $description
}

# 显示用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $username"
Write-Host "计算机名: $computername"
Write-Host "用户域: $userdomain"
Write-Host "全名: $fullname"
Write-Host "描述: $description"

# 生成随机文件名
$randomFileName = "user_info_" + (Get-Random -Maximum 99999) + ".ps1"

# 创建要保存的内容
$content = @"
# 保存的用户信息 - $(Get-Date)
`$userInfo = @{
    Username = "$($userInfo.Username)"
    ComputerName = "$($userInfo.ComputerName)"
    UserDomain = "$($userInfo.UserDomain)"
    FullName = "$($userInfo.FullName)"
    Description = "$($userInfo.Description)"
}

Write-Host "保存的用户信息："
Write-Host "用户名: $($userInfo.Username)"
Write-Host "计算机名: $($userInfo.ComputerName)"
Write-Host "用户域: $($userInfo.UserDomain)"
Write-Host "全名: $($userInfo.FullName)"
Write-Host "描述: $($userInfo.Description)"
"@

# 保存到随机命名的.ps1文件
Set-Content -Path $randomFileName -Value $content

Write-Host "用户信息已保存到文件: $randomFileName"