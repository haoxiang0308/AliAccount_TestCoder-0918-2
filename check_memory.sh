#!/bin/bash

# 检查系统内存使用情况的脚本

echo "系统内存使用情况报告"
echo "生成时间: $(date)"
echo "----------------------------------------"

# 显示总内存、已用内存和可用内存
echo "内存总览:"
free -h

echo "----------------------------------------"

# 显示内存使用百分比
echo "内存使用百分比:"
free | awk 'NR==2{printf "内存使用率: %.2f%%\n", $3*100/$2}'

echo "----------------------------------------"

# 显示详细内存信息
echo "详细内存信息:"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo "----------------------------------------"

# 如果内存使用超过80%，则发出警告
mem_usage=$(free | awk 'NR==2{printf "%.2f", $3*100/$2}')
if (( $(echo "$mem_usage > 80" | bc -l) )); then
    echo "警告: 内存使用率超过80% ($mem_usage%)"
else
    echo "内存使用正常 ($mem_usage%)"
fi

echo "----------------------------------------"
echo "报告生成完成"