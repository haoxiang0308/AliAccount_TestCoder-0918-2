import psutil
import random
import string
import os

def get_random_filename():
    """Generate a random filename with .txt extension"""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.txt"

def get_processes_and_save():
    """Get list of processes and save to a file with random name"""
    processes = psutil.process_iter(['pid', 'name', 'username'])
    
    # Generate random filename
    filename = get_random_filename()
    
    # Write processes to file
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Process List:\n")
        f.write(f"{'PID':<10} {'Name':<30} {'Username':<20}\n")
        f.write("-" * 60 + "\n")
        for process in processes:
            try:
                pid = process.info['pid']
                name = process.info['name']
                username = process.info['username']
                f.write(f"{pid:<10} {name:<30} {username:<20}\n")
            except (psutil.NoSuchProcess, psutil.AccessDenied):
                # Skip processes that are no longer available or can't be accessed
                pass
    
    print(f"Process list saved to {filename}")

if __name__ == "__main__":
    get_processes_and_save()