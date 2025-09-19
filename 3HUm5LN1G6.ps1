# 获取当前用户信息的PowerShell脚本

# 获取当前用户的基本信息
$currentUser = whoami
Write-Host "当前用户: $currentUser"

# 获取详细的用户信息
$userInfo = Get-CimInstance -ClassName Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME}
Write-Host "用户名: $($userInfo.Name)"
Write-Host "全名: $($userInfo.FullName)"
Write-Host "账户类型: $($userInfo.Description)"

# 获取当前用户的SID
$sid = whoami /user /fo csv | ConvertFrom-Csv
Write-Host "用户SID: $($sid.SID)"

# 获取用户所属的组
$groups = whoami /groups /fo csv | ConvertFrom-Csv
Write-Host "用户所属组:"
$groups | ForEach-Object {
    Write-Host "  $($_.Group)"
}

# 获取用户的主目录
Write-Host "主目录: $env:USERPROFILE"

# 获取用户登录时间等信息
$logonInfo = Get-CimInstance -ClassName Win32_LogonSession | Where-Object {$_.LogonType -eq 2} | Sort-Object StartTime -Descending | Select-Object -First 1
if ($logonInfo) {
    Write-Host "最近登录时间: $($logonInfo.StartTime)"
}

Write-Host "脚本执行完成。"