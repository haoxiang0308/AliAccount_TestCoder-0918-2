#!/bin/bash

# 运行获取用户信息的脚本，并将输出保存到一个随机命名的.sh文件中
# 首先执行获取信息的脚本，将结果存储在一个变量中
source /workspace/get_user_info.sh

# 生成一个随机的6位字母数字字符串
RANDOM_STRING=$(openssl rand -hex 3)

# 定义随机文件名
RANDOM_FILENAME="/workspace/user_info_${RANDOM_STRING}.sh"

# 将用户信息变量的内容写入随机命名的文件
echo "$USER_INFO" > "$RANDOM_FILENAME"

echo "用户信息已保存到随机命名的文件: $RANDOM_FILENAME"