import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to a PostgreSQL database using psycopg2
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
        
        print("Successfully connected to PostgreSQL database")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Example connection parameters (these would need to be updated with actual values)
    host = "localhost"  # or your PostgreSQL server address
    database = "your_database_name"
    user = "your_username"
    password = "your_password"
    port = 5432  # default PostgreSQL port
    
    # Connect to the database
    conn = connect_to_postgres(host, database, user, password, port)
    
    if conn:
        # Example: Create a cursor and execute a simple query
        cursor = conn.cursor()
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        conn.close()
        print("Connection closed")
    
    # Generate a random filename and save this script with that name
    random_filename = generate_random_filename()
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(f"/workspace/{random_filename}", 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    main()