import psycopg2
from psycopg2 import sql

def connect_to_db():
    """
    Connects to the PostgreSQL database.
    Replace the connection parameters with your actual database credentials.
    """
    try:
        # Connection parameters - replace these with your actual DB credentials
        connection = psycopg2.connect(
            host="localhost",      # e.g., localhost, or an IP address
            database="your_db_name",
            user="your_username",
            password="your_password",
            port="5432"            # Default PostgreSQL port
        )

        cursor = connection.cursor()

        # Print PostgreSQL version
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL Database connected. Version: {db_version[0]}")

        return connection, cursor

    except (Exception, psycopg2.Error) as error:
        print("Error while connecting to PostgreSQL:", error)
        return None, None

def close_connection(connection, cursor):
    """
    Closes the database connection and cursor.
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
    print("PostgreSQL connection is closed.")

# Example usage
if __name__ == "__main__":
    conn, cur = connect_to_db()
    if conn and cur:
        # Perform your database operations here
        # For example, fetching data:
        # cur.execute("SELECT * FROM your_table;")
        # records = cur.fetchall()
        # print(records)

        close_connection(conn, cur)