#!/bin/bash

# Script to check system memory usage and save it to a file with a random name

# Get memory usage information
memory_info=$(free -h)

# Generate a random filename
random_filename=$(mktemp --suffix=.txt)

# Save the memory information to the randomly named file
echo "$memory_info" > "$random_filename"

echo "Memory usage information saved to: $random_filename"
cat "$random_filename"