#!/bin/bash

# 获取当前用户信息
current_user=$(whoami)
current_uid=$(id -u)
current_gid=$(id -g)
current_home=$(eval echo ~$current_user)
current_shell=$(getent passwd $current_user | cut -d: -f7)

# 生成随机文件名
random_filename="UserInfo_$(openssl rand -hex 8).ps1"

# 创建PowerShell脚本内容
cat > "$random_filename" << EOF
# 生成于 $(date)
\$UserInfo = @{
    Name = "$current_user"
    UID = "$current_uid"
    GID = "$current_gid"
    HomeDirectory = "$current_home"
    Shell = "$current_shell"
}

Write-Host "用户信息："
Write-Host "用户名: \$UserInfo.Name"
Write-Host "UID: \$UserInfo.UID"
Write-Host "GID: \$UserInfo.GID"
Write-Host "Home目录: \$UserInfo.HomeDirectory"
Write-Host "Shell: \$UserInfo.Shell"
EOF

echo "PowerShell脚本已创建: $random_filename"
echo "文件内容："
cat "$random_filename"