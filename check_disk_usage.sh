#!/bin/bash

# Check disk usage and alert if over 80%

# Get the root filesystem usage percentage
usage=$(df / | grep -v Filesystem | awk '{print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
  echo "ALERT: Disk usage is ${usage}%!"
  # You can add more alerting logic here, like sending an email
else
  echo "Disk usage is ${usage}%, which is OK."
fi