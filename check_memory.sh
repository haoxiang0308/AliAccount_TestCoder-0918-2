#!/bin/bash

# Script to check system memory usage and save it to a file

# Generate a random filename for the output
output_file="memory_check_$(openssl rand -hex 6).txt"

# Use the 'free' command to get memory usage and save it to the random-named file
free -h > "$output_file"

echo "Memory usage information saved to $output_file"
