#!/bin/bash

# Script to check system memory usage and save output to a file

# Get memory usage information using the 'free' command
memory_info=$(free -h)

# Generate a random filename
random_filename=$(mktemp --suffix=.txt)

# Save the memory information to the random file
echo "$memory_info" > "$random_filename"

# Print the name of the file where the information was saved
echo "Memory usage information saved to: $random_filename"

# Optionally, print the content of the file to the terminal
cat "$random_filename"
