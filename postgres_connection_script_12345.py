import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_name():
    """Generate a random name for test purposes"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(8))

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would need to be updated with actual values
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Example: Create a table (optional)
        table_name = f"test_table_{generate_random_name()}"
        create_table_query = sql.SQL("""
            CREATE TABLE IF NOT EXISTS {} (
                id SERIAL PRIMARY KEY,
                name VARCHAR(100),
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
        """).format(sql.Identifier(table_name))
        
        cursor.execute(create_table_query)
        print(f"Table '{table_name}' created or already exists.")
        
        # Example: Insert some data
        insert_query = sql.SQL("INSERT INTO {} (name) VALUES (%s)").format(sql.Identifier(table_name))
        cursor.execute(insert_query, (f"Sample entry {generate_random_name()}",))
        connection.commit()
        print("Data inserted successfully.")
        
        # Example: Query the data
        select_query = sql.SQL("SELECT * FROM {}").format(sql.Identifier(table_name))
        cursor.execute(select_query)
        records = cursor.fetchall()
        print(f"Data in table '{table_name}':")
        for record in records:
            print(record)
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        print("PostgreSQL connection is closed.")
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        if connection:
            cursor.close()
            connection.close()
            print("PostgreSQL connection is closed.")

if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL...")
    connect_to_postgres()