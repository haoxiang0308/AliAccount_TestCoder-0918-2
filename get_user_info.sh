#!/bin/bash
# 获取当前用户名
USER_NAME=$(whoami)
# 获取用户的家目录
HOME_DIR=$(echo $HOME)
# 获取当前用户的用户ID
USER_ID=$(id -u)
# 获取当前用户的组ID
GROUP_ID=$(id -g)

# 打印用户信息
echo "当前用户名: $USER_NAME"
echo "家目录: $HOME_DIR"
echo "用户ID: $USER_ID"
echo "组ID: $GROUP_ID"

# 将信息保存到一个随机命名的文件
OUTPUT_FILE="/workspace/user_info_$(openssl rand -hex 6).txt"
echo "用户信息已保存到: $OUTPUT_FILE"
cat > "$OUTPUT_FILE" << EOF
当前用户名: $USER_NAME
家目录: $HOME_DIR
用户ID: $USER_ID
组ID: $GROUP_ID
EOF
