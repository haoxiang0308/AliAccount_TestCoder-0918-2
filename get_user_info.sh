#!/bin/bash

# 获取当前用户名
USERNAME=$(whoami)

# 获取当前用户的用户ID
USER_ID=$(id -u)

# 获取当前用户的组ID
GROUP_ID=$(id -g)

# 获取当前用户的主目录
HOME_DIR=$(echo $HOME)

# 获取当前用户的shell
SHELL_PATH=$(echo $SHELL)

# 打印用户信息到终端
echo "当前用户信息:"
echo "用户名: $USERNAME"
echo "用户ID: $USER_ID"
echo "组ID: $GROUP_ID"
echo "主目录: $HOME_DIR"
echo "默认Shell: $SHELL_PATH"

# 将用户信息写入变量，准备保存到文件
USER_INFO="当前用户信息:
用户名: $USERNAME
用户ID: $USER_ID
组ID: $GROUP_ID
主目录: $HOME_DIR
默认Shell: $SHELL_PATH"