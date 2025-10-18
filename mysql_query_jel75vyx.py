import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables from .env file if present
load_dotenv()

def execute_select_query():
    """
    Connects to MySQL database and executes a SELECT query.
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # You can set these as environment variables or modify the values directly
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database_name')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - modify this as needed
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            
            # Execute the query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [i[0] for i in cursor.description]
            print(f"Column names: {column_names}")
            
            # Print the records
            print(f"Total number of rows: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed")

def execute_custom_query(query):
    """
    Executes a custom SELECT query passed as a parameter.
    
    Args:
        query (str): The SELECT query to execute
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database_name')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Connected to MySQL database: {database}")
            
            cursor = connection.cursor()
            cursor.execute(query)
            
            records = cursor.fetchall()
            column_names = [i[0] for i in cursor.description]
            
            print(f"Columns: {column_names}")
            print(f"Number of rows returned: {cursor.rowcount}")
            
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while executing query: {e}")
        
    finally:
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection closed")

if __name__ == "__main__":
    print("Executing default SELECT query...")
    execute_select_query()
    
    print("\n" + "="*50 + "\n")
    
    # Example of executing a custom query
    custom_query = "SELECT COUNT(*) FROM your_table_name;"
    print(f"Executing custom query: {custom_query}")
    execute_custom_query(custom_query)