# Python script to get a list of processes and save to a file with a random name
import psutil
import random
import string

def generate_random_filename(length=10, prefix="processes_", suffix=".csv"):
    """Generates a random filename with a given prefix and suffix."""
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=length))
    return f"{prefix}{random_chars}{suffix}"

# Get a list of all running processes
processes = []
for proc in psutil.process_iter(['pid', 'name', 'username']):
    try:
        # Get process info as a dictionary
        proc_info = proc.info
        processes.append(proc_info)
    except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
        # Handle processes that might have disappeared or are inaccessible
        pass

# Generate a random filename
random_filename = generate_random_filename()

# Save the process list to the randomly named file
with open(random_filename, 'w') as f:
    # Write CSV header
    f.write("PID,Name,Username\n")
    # Write process data
    for proc in processes:
        f.write(f"{proc['pid']},{proc['name']},{proc['username']}\n")

print(f"Process list saved to {random_filename}")