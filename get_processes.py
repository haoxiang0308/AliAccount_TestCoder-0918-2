import psutil
import random
import string

# Generate a random filename
random_filename = "processes_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".txt"

# Get the list of processes and write to the randomly named file
with open(random_filename, 'w') as f:
    f.write("PID\tName\n")
    for proc in psutil.process_iter(['pid', 'name']):
        try:
            f.write(f"{proc.info['pid']}\t{proc.info['name']}\n")
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            # Handle potential errors when accessing process information
            pass

print(f"Process list exported to {random_filename}")