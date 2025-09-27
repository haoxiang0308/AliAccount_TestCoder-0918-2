#!/bin/bash

# 检查系统内存使用情况并保存到随机命名的.sh文件中

# 获取当前时间戳用于生成随机文件名
timestamp=$(date +%s%N)
random_filename="/tmp/memory_check_${timestamp}.sh"

# 创建包含内存检查命令的脚本内容
cat << 'EOF' > "$random_filename"
#!/bin/bash
echo "检查内存使用情况..."
free -h
echo "-------------------"
echo "详细内存信息:"
cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"
EOF

# 使生成的脚本具有可执行权限
chmod +x "$random_filename"

echo "内存检查脚本已创建在: $random_filename"
echo "脚本内容如下:"
cat "$random_filename"
