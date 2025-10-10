#!/bin/bash
# 获取当前用户名
USERNAME=$(whoami)
# 获取当前用户的主目录
HOMEDIR=$(eval echo ~$USERNAME)
# 获取当前用户的用户ID
USERID=$(id -u $USERNAME)
# 获取当前用户的组ID
GROUPID=$(id -g $USERNAME)
# 获取当前用户的完整名称（GECOS字段）
FULLNAME=$(getent passwd $USERNAME | cut -d: -f5 | cut -d, -f1)

echo "当前用户信息:"
echo "用户名: $USERNAME"
echo "用户ID: $USERID"
echo "组ID: $GROUPID"
echo "主目录: $HOMEDIR"
echo "完整名称: $FULLNAME"
