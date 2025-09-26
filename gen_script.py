import random
import string

# 生成一个随机的 .ps1 文件名
random_name = 'user_info_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.ps1'
script_content = '''
# PowerShell script to get current user information
$UserInfo = Get-CimInstance -ClassName Win32_ComputerSystem
$UserName = $UserInfo.UserName
$UserDomain = $UserInfo.Domain

Write-Output "Current User Information:"
Write-Output "-------------------------"
Write-Output "Domain: $UserDomain"
Write-Output "User Name: $UserName"
'''

# 写入文件
with open(f'/workspace/powershell_scripts/{random_name}', 'w') as f:
    f.write(script_content)

print(f"PowerShell script created: {random_name}")
