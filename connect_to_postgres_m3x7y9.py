import psycopg2
from psycopg2 import sql

def connect_to_db():
    """Connects to the PostgreSQL database."""
    try:
        # Replace these connection details with your actual database credentials
        connection = psycopg2.connect(
            user="your_username",
            password="your_password",
            host="127.0.0.1",  # or your database server's host
            port="5432",       # or your database server's port
            database="your_database_name"
        )

        cursor = connection.cursor()
        # Print PostgreSQL Connection properties
        print(connection.get_dsn_parameters(), "\n")

        # Print PostgreSQL version
        cursor.execute("SELECT version();")
        record = cursor.fetchone()
        print("You are connected to - ", record, "\n")

        return connection, cursor

    except (Exception, psycopg2.OperationalError) as error:
        print("Error while connecting to PostgreSQL", error)
        return None, None

def close_connection(connection, cursor):
    """Closes the database connection and cursor."""
    if cursor:
        cursor.close()
    if connection:
        connection.close()
    print("PostgreSQL connection is closed")

if __name__ == "__main__":
    conn, cur = connect_to_db()
    if conn and cur:
        # Perform database operations here
        # Example: cur.execute("SELECT * FROM your_table;")
        close_connection(conn, cur)