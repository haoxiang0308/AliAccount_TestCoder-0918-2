#!/bin/bash

# Script to check disk usage and alert if over 80%
# Author: Assistant

# Get disk usage percentage (using / partition as an example)
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is over 80%
if [ "$USAGE" -gt 80 ]; then
    echo "WARNING: Disk usage is at ${USAGE}% which exceeds the 80% threshold!"
    # Optionally send email or other alert here
    exit 1
else
    echo "Disk usage is at ${USAGE}%. All good."
    exit 0
fi