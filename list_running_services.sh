#!/bin/bash

# Script to list running services and save to a file with random name

# Check if systemctl is available (for systemd-based systems)
if command -v systemctl &> /dev/null; then
    # Get running services using systemctl
    running_services=$(systemctl list-units --type=service --state=running --no-pager)
    
    # Generate a random filename
    random_filename="running_services_$(shuf -i 1000-9999 -n 1).txt"
    
    # Save the running services to the file
    echo "$running_services" > "$random_filename"
    
    echo "Running services saved to file: $random_filename"
    echo "Found $(echo "$running_services" | grep -c 'running' || echo 0) running services"
else
    # For systems without systemctl, use service command (older systems)
    if command -v service &> /dev/null; then
        # Get all services and try to identify running ones
        all_services=$(service --status-all 2>/dev/null)
        
        # In some systems, [ + ] indicates running services, in others different indicators
        # We'll try to identify any potentially running services
        running_services=$(echo "$all_services" | grep -E "\[\+\]|\[ +\]" || echo "$all_services" | grep "?")
        
        # Generate a random filename
        random_filename="running_services_$(shuf -i 1000-9999 -n 1).txt"
        
        # Save all services (to show what's available) or just running ones if found
        if [ -n "$running_services" ] && [ "$running_services" != "$all_services" ]; then
            echo "$running_services" > "$random_filename"
            echo "Running services saved to file: $random_filename"
            echo "Found $(echo "$running_services" | wc -l) running services"
        else
            # If no clear running services found, save all services to show system state
            echo "$all_services" > "$random_filename"
            echo "All services (status unknown) saved to file: $random_filename"
            echo "Found $(echo "$all_services" | wc -l) total services"
        fi
    else
        # Alternative approach: check running processes that might be services/daemons
        running_processes=$(ps aux | grep -v grep | grep -E "(systemd|service|daemon|init)" | head -10)
        
        # Generate a random filename
        random_filename="running_services_$(shuf -i 1000-9999 -n 1).txt"
        
        # Save the running processes to the file
        echo "$running_processes" > "$random_filename"
        
        echo "Running services/daemons saved to file: $random_filename"
        echo "Found $(echo "$running_processes" | wc -l) running processes matching service/daemon pattern"
    fi
fi