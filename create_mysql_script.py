import mysql.connector
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_mysql_select_script():
    """Create a Python script that executes a SELECT query on MySQL"""
    script_content = '''#!/usr/bin/env python3
"""
MySQL SELECT Query Executor
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error

def connect_and_query():
    """Connect to MySQL database and execute SELECT query"""
    connection = None
    try:
        # Database connection parameters
        connection = mysql.connector.connect(
            host='localhost',       # Replace with your host
            database='test_db',     # Replace with your database name
            user='your_username',   # Replace with your username
            password='your_password' # Replace with your password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute SELECT query
            query = "SELECT * FROM your_table LIMIT 10"  # Replace with your table name
            cursor.execute(query)
            
            # Fetch all rows
            records = cursor.fetchall()
            
            print(f"Total number of rows: {cursor.rowcount}")
            
            # Print rows
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connection
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    connect_and_query()
'''
    return script_content

def main():
    # Generate random filename
    filename = generate_random_filename()
    print(f"Random filename generated: {filename}")
    
    # Create script content
    script_content = create_mysql_select_script()
    
    # Write to file
    with open(filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved to {filename}")
    print("Remember to update the database connection parameters before running the script.")

if __name__ == "__main__":
    main()