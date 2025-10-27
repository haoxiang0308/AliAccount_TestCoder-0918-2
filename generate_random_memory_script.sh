#!/bin/bash

# Generate a random filename with .sh extension
random_name="memory_check_$(date +%s)_$$.sh"

# Copy the memory check script to the randomly named file
cat > "/workspace/$random_name" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h

echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "Memory Usage Percentage:"
echo "========================"
used_mem=$(free | grep Mem | awk '{printf "%.2f", $3/$2 * 100.0}')
echo "Memory Usage: $used_mem%"

echo ""
echo "Top 5 Memory-Consuming Processes:"
echo "=================================="
ps aux --sort=-%mem | head -6
EOF

# Make the randomly named script executable
chmod +x "/workspace/$random_name"

echo "Memory check script saved to: /workspace/$random_name"