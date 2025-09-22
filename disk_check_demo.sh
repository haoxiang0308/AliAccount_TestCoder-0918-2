#!/bin/bash

# Script to check disk usage and alert if over 90% (to demonstrate warning)
# Author: Assistant

# Get disk usage percentage (using / partition as an example)
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is over 90% (to demonstrate warning condition)
if [ "$USAGE" -gt 90 ]; then
    echo "WARNING: Disk usage is at ${USAGE}% which exceeds the 90% threshold!"
    # Optionally send email or other alert here
    exit 1
else
    echo "Disk usage is at ${USAGE}%. All good."
    exit 0
fi