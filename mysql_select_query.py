import mysql.connector
from mysql.connector import Error
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def execute_select_query():
    """
    Connect to MySQL and execute a SELECT query
    """
    try:
        # Database connection parameters - these would need to be updated with actual credentials
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            cursor = connection.cursor()
            
            # Example SELECT query - replace with your actual table and query
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual query
            
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def create_script_file():
    """Create the Python script file with MySQL SELECT query"""
    
    script_content = '''import mysql.connector
from mysql.connector import Error

def execute_select_query():
    """
    Connect to MySQL and execute a SELECT query
    """
    try:
        # Database connection parameters - these would need to be updated with actual credentials
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            cursor = connection.cursor()
            
            # Example SELECT query - replace with your actual table and query
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual query
            
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_select_query()
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"MySQL SELECT query script created successfully: {random_filename}")
    return random_filename

if __name__ == "__main__":
    filename = create_script_file()
    print(f"Created file: {filename}")