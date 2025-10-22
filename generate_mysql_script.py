import mysql.connector
from mysql.connector import Error
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    return f"mysql_query_{random_string}.py"

def create_mysql_select_script(filename):
    """Creates a Python script that executes a SELECT query on MySQL"""
    script_content = '''import mysql.connector
from mysql.connector import Error
import os

def execute_select_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    connection = None
    try:
        # Database connection parameters - using environment variables or defaults
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'testdb')
        user = os.getenv('DB_USER', 'root')
        password = os.getenv('DB_PASSWORD', 'password')
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - modify this as needed
            select_query = "SELECT * FROM information_schema.tables LIMIT 5;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Print column names
            column_names = [desc[0] for desc in cursor.description]
            print("Column names:", column_names)
            
            # Print records
            print(f"Total number of records: {cursor.rowcount}")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    print("Starting MySQL SELECT query execution...")
    execute_select_query()
'''
    
    with open(filename, 'w') as file:
        file.write(script_content)
    
    print(f"MySQL SELECT query script created: {filename}")

# Generate random filename and create the script
random_filename = generate_random_filename()
create_mysql_select_script(random_filename)