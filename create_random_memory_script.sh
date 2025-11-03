#!/bin/bash

# Generate a random name for the memory check script
random_name="memory_check_$(openssl rand -hex 8).sh"

# Create the memory check script with random name
cat > "$random_name" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h

echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo

echo ""
echo "Memory Usage by Processes (top 10):"
echo "=================================="
ps aux --sort=-%mem | head -11
EOF

# Make the script executable
chmod +x "$random_name"

echo "Memory check script created: $random_name"