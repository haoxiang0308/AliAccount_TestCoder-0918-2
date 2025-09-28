#!/bin/bash

# 生成一个随机文件名，格式为 memory_report_YYYYMMDD_HHMMSS.txt
timestamp=$(date +"%Y%m%d_%H%M%S")
random_suffix=$RANDOM
report_file="/workspace/memory_report_${timestamp}_${random_suffix}.txt"

# 获取内存使用情况并保存到随机命名的文件中
free -h > "$report_file"

# 检查命令是否成功执行
if [ $? -eq 0 ]; then
    echo "内存使用情况已保存到 $report_file"
else
    echo "获取内存使用情况时出错"
    exit 1
fi