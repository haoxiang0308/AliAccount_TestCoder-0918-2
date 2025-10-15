import psycopg2
from psycopg2 import sql
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_postgres_connection_script():
    """Create and save a PostgreSQL connection script to a randomly named file"""
    
    # The content of the PostgreSQL connection script
    script_content = '''import psycopg2

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Establish the connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        print("PostgreSQL connection closed.")
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

# Example usage
if __name__ == "__main__":
    # Database connection parameters
    # Note: Replace these with your actual database credentials
    DB_HOST = "localhost"  # Replace with your host
    DB_NAME = "your_database"  # Replace with your database name
    DB_USER = "your_username"  # Replace with your username
    DB_PASSWORD = "your_password"  # Replace with your password
    DB_PORT = 5432  # Default PostgreSQL port
    
    # Connect to the database
    connect_to_postgres(DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, DB_PORT)
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PostgreSQL connection script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_postgres_connection_script()