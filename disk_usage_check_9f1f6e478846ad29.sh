#!/bin/bash

# Script to check disk usage and alert if over 80%
# File name: disk_usage_check_9f1f6e478846ad29.sh

# Get disk usage percentage (using / partition)
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80%
if [ "$USAGE" -gt 80 ]; then
    echo "WARNING: Disk usage is at ${USAGE}% which exceeds 80% threshold!"
    # Optionally send email or other notifications here
    # echo "WARNING: Disk usage is at ${USAGE}% which exceeds 80% threshold!" | mail -s "Disk Usage Alert" admin@example.com
else
    echo "Disk usage is at ${USAGE}%. All good!"
fi