import mysql.connector
from mysql.connector import Error
import uuid

def execute_select_query():
    """
    Connects to a MySQL database and executes a SELECT query.
    Results are printed to the console.
    """
    connection = None
    try:
        # --- Configuration: Update these values ---
        host = 'localhost'  # e.g., 'localhost', '127.0.0.1', or a remote address
        database = 'your_database_name'
        user = 'your_username'
        password = 'your_password'
        table_name = 'your_table_name'
        # --- End Configuration ---

        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            # Example query - modify the SELECT statement as needed
            select_query = f"SELECT * FROM {table_name};"
            cursor.execute(select_query)
            
            # Fetch all rows
            records = cursor.fetchall()
            
            print(f"Total number of rows in {table_name}: {cursor.rowcount}")
            print("\n--- Data from table ---")
            for row in records:
                print(row)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
    
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("\nMySQL connection is closed.")

if __name__ == "__main__":
    print(f"Running query script with random ID: {uuid.uuid4()}")
    execute_select_query()
