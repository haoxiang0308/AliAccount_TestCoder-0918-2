#!/bin/bash

# 生成随机文件名
random_filename="point_$(date +%s%N | cut -c1-13).txt"

# 坐标点数据
point_data="Point(3.5, 4.2)"

# 将坐标点数据写入随机命名的文件
echo "$point_data" > "$random_filename"

echo "Created file: $random_filename"
echo "Point data: $point_data"

# 显示文件内容以确认
echo "File contents:"
cat "$random_filename"