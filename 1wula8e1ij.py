import mysql.connector
from mysql.connector import Error
import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def execute_select_query():
    """Execute a SELECT query on MySQL database"""
    connection = None
    try:
        # Database connection parameters
        connection = mysql.connector.connect(
            host='localhost',
            database='testdb',
            user='root',
            password='password'
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            # Example SELECT query
            query = "SELECT * FROM users LIMIT 10"
            cursor.execute(query)
            
            # Fetch all results
            records = cursor.fetchall()
            print("Total number of rows in users table: ", cursor.rowcount)
            
            print("\nPrinting each row's column values:")
            for row in records:
                print(f"ID: {row[0]}, Name: {row[1]}, Email: {row[2]}")
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("\nMySQL connection is closed")

if __name__ == "__main__":
    # Generate random filename
    filename = create_random_filename()
    print(f"Script will be saved as: {filename}")
    
    # Execute the query
    execute_select_query()