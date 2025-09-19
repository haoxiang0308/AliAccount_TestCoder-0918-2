#!/bin/bash

echo "=== System Memory Usage Report ==="
date
echo "---------------------------------"

# Get memory information in kilobytes
MEM_INFO=$(free -k)
echo "$MEM_INFO"
echo ""

# Extract values (second row: Mem, third column: used, fourth column: free, second column: total)
MEM_TOTAL=$(echo "$MEM_INFO" | awk 'NR==2{print $2}')
MEM_USED=$(echo "$MEM_INFO" | awk 'NR==2{print $3}')
MEM_FREE=$(echo "$MEM_INFO" | awk 'NR==2{print $4}')
MEM_AVAILABLE=$(echo "$MEM_INFO" | awk 'NR==2{print $7}') # Available memory (more accurate)

# Calculate percentage used, handling systems without bc
if command -v bc &> /dev/null; then
    # Use bc for floating point arithmetic if available
    MEM_PERCENT=$(echo "scale=2; $MEM_USED * 100 / $MEM_TOTAL" | bc)
else
    # Fallback to integer arithmetic with awk if bc is not available
    MEM_PERCENT=$(awk "BEGIN {printf \"%.2f\", ($MEM_USED / $MEM_TOTAL) * 100}")
fi

echo "Summary:"
echo "  Total Memory: $MEM_TOTAL KB"
echo "  Used Memory: $MEM_USED KB ($MEM_PERCENT%)"
echo "  Free Memory: $MEM_FREE KB"
echo "  Available Memory: $MEM_AVAILABLE KB"
echo ""

# Check if usage is high (using awk for comparison to avoid bc dependency)
if (( $(echo "$MEM_PERCENT > 80.0" | awk '{print ($1 > 80)}') )); then
    echo "WARNING: Memory usage is critically high (${MEM_PERCENT}%)."
else
    echo "Memory usage is within normal limits (${MEM_PERCENT}%)."
fi

echo "---------------------------------"
