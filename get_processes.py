import psutil
import random
import string

# Generate a random filename
random_filename = "process_list_" + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + ".txt"

# Get the list of processes
processes = psutil.process_iter()

# Write the process list to the file
with open(random_filename, 'w', encoding='utf-8') as f:
    for process in processes:
        try:
            # Get process name, PID, and status
            process_info = f"Name: {process.name()}, PID: {process.pid}, Status: {process.status()}\n"
            f.write(process_info)
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            # Handle potential errors when accessing process information
            pass

print(f"Process list saved to {random_filename}")