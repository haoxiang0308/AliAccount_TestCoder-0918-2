import psycopg2
from psycopg2 import sql

def connect_to_db():
    """
    Connects to a PostgreSQL database using psycopg2.

    Make sure to replace the connection parameters with your actual database details.
    """
    try:
        # Connection parameters - Replace these with your actual database details
        connection_params = {
            'host': 'localhost',      # or the IP address of your database server
            'database': 'your_db',    # your database name
            'user': 'your_user',      # your database user
            'password': 'your_pass',  # your database password
            'port': '5432'            # default PostgreSQL port
        }

        # Attempt to establish a connection
        connection = psycopg2.connect(**connection_params)

        # Create a cursor object
        cursor = connection.cursor()

        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")

        # Close the cursor and connection
        cursor.close()
        connection.close()

        return True

    except (Exception, psycopg2.Error) as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return False

if __name__ == "__main__":
    connect_to_db()