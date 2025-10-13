#!/bin/bash

# Check disk usage and alert if over 80%

# Get the disk usage percentage for the root filesystem
usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is ${usage}%"
    # You can add more actions here, like sending an email
    # mail -s "Disk Usage Alert" admin@example.com <<< "Disk usage on server is ${usage}%"
else
    echo "Disk usage is normal: ${usage}%"
fi