import mysql.connector
import os
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Get database connection details from environment variables or use defaults
        config = {
            'user': os.getenv('MYSQL_USER', 'root'),
            'password': os.getenv('MYSQL_PASSWORD', ''),
            'host': os.getenv('MYSQL_HOST', 'localhost'),
            'database': os.getenv('MYSQL_DATABASE', 'test'),
            'raise_on_warnings': True
        }
        
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()
        
        # Example SELECT query - you can modify this as needed
        query = "SELECT * FROM information_schema.tables LIMIT 10;"
        cursor.execute(query)
        
        # Fetch results
        results = cursor.fetchall()
        
        print(f"Query executed successfully. Found {len(results)} rows.")
        
        # Print the results
        for row in results:
            print(row)
        
        # Close connections
        cursor.close()
        cnx.close()
        
        return results
        
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        return None

if __name__ == "__main__":
    # Install mysql-connector-python if not already installed
    try:
        import mysql.connector
    except ImportError:
        import subprocess
        import sys
        subprocess.check_call([sys.executable, "-m", "pip", "install", "mysql-connector-python"])
        import mysql.connector
    
    print("Executing MySQL SELECT query...")
    results = execute_mysql_select()
    if results:
        print("Query completed successfully!")
    else:
        print("Query failed or returned no results.")