import mysql.connector
from mysql.connector import Error
import uuid

def execute_select_query():
    """
    Connects to a MySQL database and executes a SELECT query.
    This function demonstrates how to connect to MySQL and retrieve data.
    """
    connection = None
    try:
        # Database connection parameters - these should be modified according to your setup
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create a cursor object to execute SQL queries
            cursor = connection.cursor()
            
            # Execute a SELECT query - replace this with your actual table and columns
            query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual query
            cursor.execute(query)
            
            # Fetch all records from the executed query
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            
            print(f"Total number of records: {cursor.rowcount}")
            
            # Print each record
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close the connection
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

# Generate a random name for the script execution
random_id = str(uuid.uuid4())[:8]

if __name__ == "__main__":
    print(f"Executing MySQL SELECT query - Run ID: {random_id}")
    execute_select_query()