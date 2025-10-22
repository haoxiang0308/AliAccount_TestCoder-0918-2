import psutil
import random
import string

def get_random_filename():
    """Generate a random filename with a .txt extension"""
    random_name = "processes_" + str(random.randint(10000, 99999)) + ".txt"
    return random_name

def get_processes_and_save():
    """Get list of processes and save to a file with random name"""
    random_filename = get_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write("Process List:\n")
        f.write("{:<20} {:<10} {:<30}\n".format("Name", "PID", "Status"))
        f.write("-" * 60 + "\n")
        
        for proc in psutil.process_iter(['pid', 'name', 'status']):
            try:
                process_info = proc.info
                f.write("{:<20} {:<10} {:<30}\n".format(
                    process_info['name'][:19] if len(process_info['name']) > 19 else process_info['name'],
                    str(process_info['pid']),
                    process_info['status']
                ))
            except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
                # Handle cases where process information is not accessible
                pass
    
    print(f"Process list saved to {random_filename}")

if __name__ == "__main__":
    get_processes_and_save()