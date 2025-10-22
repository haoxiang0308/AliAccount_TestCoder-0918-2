import mysql.connector
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_mysql_select_script():
    """
    Creates a Python script that executes a SELECT query on MySQL with a random filename
    """
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Content for the MySQL script
    script_content = '''import mysql.connector

def execute_mysql_query():
    """
    Connect to MySQL and execute a SELECT query
    """
    try:
        # Database connection parameters - these would need to be configured for your specific database
        config = {
            'user': 'your_username',
            'password': 'your_password',
            'host': 'localhost',  # or your MySQL server address
            'database': 'your_database',
            'raise_on_warnings': True
        }
        
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()
        
        # Example SELECT query - replace with your actual query
        query = "SELECT * FROM your_table LIMIT 10;"
        cursor.execute(query)
        
        # Fetch all results
        results = cursor.fetchall()
        
        # Print results
        for row in results:
            print(row)
            
        print(f"Query executed successfully. Found {len(results)} rows.")
        
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if cnx:
            cnx.close()

if __name__ == "__main__":
    execute_mysql_query()
'''
    
    # Write the script to the randomly named file
    filepath = os.path.join('/workspace', random_filename)
    with open(filepath, 'w') as f:
        f.write(script_content)
    
    print(f"MySQL SELECT script created successfully: {filepath}")
    return filepath

if __name__ == "__main__":
    created_file = create_mysql_select_script()
    print(f"Randomly named MySQL script saved as: {created_file}")