#!/bin/bash

# Check disk usage and alert if over 80%

# Get disk usage percentage (using df command, taking the Use% column)
disk_usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if disk usage is greater than 80%
if [ "$disk_usage" -gt 80 ]; then
    echo "ALERT: Disk usage is at ${disk_usage}%!"
    # You can add additional alert mechanisms here (email, logging, etc.)
else
    echo "Disk usage is at ${disk_usage}%, which is within acceptable limits."
fi

exit 0