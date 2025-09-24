#!/bin/bash

# Get the disk usage percentage for the root filesystem
usage=$(df / | grep -v Filesystem | awk '{print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is at ${usage}%!"
    # You can add more alerting logic here, like sending an email
else
    echo "Disk usage is at ${usage}%, which is OK."
fi