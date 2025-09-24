#!/bin/bash

# 检查系统内存使用情况并保存到随机命名的.sh文件中

# 生成一个随机的文件名
random_filename=$(mktemp --suffix=.sh)

# 获取内存使用情况
memory_info=$(free -h)

# 将内存信息写入随机命名的文件
echo "系统内存使用情况报告 - $(date)" > "$random_filename"
echo "$memory_info" >> "$random_filename"

echo "内存使用情况已保存到: $random_filename"
cat "$random_filename"