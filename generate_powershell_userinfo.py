import os
import random
import string

def generate_powershell_script():
    # PowerShell脚本内容，用于获取当前用户信息
    powershell_content = '''# 获取当前用户信息
Write-Host "当前用户信息："
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Host "用户名: $($currentUser.Name)"
Write-Host "用户类型: $($currentUser.User)"
Write-Host "认证类型: $($currentUser.AuthenticationType)"

# 获取当前登录的用户名
Write-Host "登录用户名: $env:USERNAME"
Write-Host "用户域: $env:USERDOMAIN"
Write-Host "用户主目录: $env:USERPROFILE"
Write-Host "计算机名: $env:COMPUTERNAME"
'''
    
    # 生成随机文件名
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    full_filename = f"{random_filename}.ps1"
    
    # 将PowerShell内容写入文件
    with open(full_filename, 'w', encoding='utf-8') as f:
        f.write(powershell_content)
    
    print(f"PowerShell脚本已创建: {full_filename}")
    return full_filename

if __name__ == "__main__":
    generate_powershell_script()