#!/bin/bash

# 检查系统内存使用情况脚本

echo "=== 系统内存使用情况 ==="
echo ""

# 显示总体内存信息
echo "--- 总体内存信息 ---"
free -h

echo ""

# 显示详细内存信息
echo "--- 详细内存信息 ---"
cat /proc/meminfo | head -20

echo ""

# 计算内存使用百分比
echo "--- 内存使用百分比 ---"
total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
available=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
used=$((total - available))
percentage=$(awk "BEGIN {printf \"%.2f\", ($used/$total)*100}")
echo "总内存: $((total/1024)) MB"
echo "已使用: $((used/1024)) MB"
echo "可用内存: $((available/1024)) MB"
echo "使用率: ${percentage}%"

echo ""
echo "=== 检查完成 ==="
