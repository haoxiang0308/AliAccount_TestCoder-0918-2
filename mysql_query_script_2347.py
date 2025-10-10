import mysql.connector
import os

# Configuration dictionary for database connection
# It's recommended to use environment variables for sensitive data
config = {
    'user': os.getenv('DB_USER', 'your_username'),
    'password': os.getenv('DB_PASSWORD', 'your_password'),
    'host': os.getenv('DB_HOST', 'localhost'),
    'database': os.getenv('DB_NAME', 'your_database'),
    'raise_on_warnings': True
}

def execute_select_query(query):
    """
    Connects to the MySQL database and executes a SELECT query.
    Prints the results.
    """
    try:
        # Establish connection
        cnx = mysql.connector.connect(**config)
        cursor = cnx.cursor()

        # Execute the query
        cursor.execute(query)

        # Fetch all rows from the executed query
        rows = cursor.fetchall()

        # Get column names
        columns = cursor.column_names

        # Print column headers
        print("\t".join(columns))

        # Print each row
        for row in rows:
            print("\t".join(str(col) for col in row))

    except mysql.connector.Error as err:
        print(f"Error: {err}")

    finally:
        # Close connections
        if 'cnx' in locals() and cnx.is_connected():
            cursor.close()
            cnx.close()
            print("\nMySQL connection is closed.")

# Example usage
if __name__ == "__main__":
    # Replace 'SELECT * FROM your_table LIMIT 5;' with your actual query
    query_to_execute = "SELECT * FROM your_table LIMIT 5;"
    execute_select_query(query_to_execute)
