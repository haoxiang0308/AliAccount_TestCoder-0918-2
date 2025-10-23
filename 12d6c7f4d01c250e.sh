#!/bin/bash

# Check disk usage and alert if over 80%

# Get the disk usage percentage (removing the % symbol)
usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is at ${usage}%"
    # You could add additional alerting here (email, log, etc.)
else
    echo "Disk usage is at ${usage}% - within acceptable range"
fi