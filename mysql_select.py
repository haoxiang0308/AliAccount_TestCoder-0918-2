import mysql.connector
from mysql.connector import Error
import random
import string

def execute_select_query():
    """
    Connects to a MySQL database and executes a SELECT query.
    Replace the connection parameters and query with your specific details.
    """
    connection = None
    try:
        # Example connection parameters - replace with your actual database details
        connection = mysql.connector.connect(
            host='localhost',  # or your MySQL server address
            database='your_database_name',
            user='your_username',
            password='your_password'
        )

        if connection.is_connected():
            cursor = connection.cursor()
            # Example SELECT query - replace with your actual query
            select_query = "SELECT * FROM your_table_name LIMIT 5;"
            cursor.execute(select_query)
            records = cursor.fetchall()

            print(f"Query executed successfully. Found {len(records)} rows.")
            for row in records:
                print(row)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed.")

if __name__ == "__main__":
    execute_select_query()
