import mysql.connector
import uuid

# Database configuration - Replace these with your actual database details
config = {
    'user': 'your_username',
    'password': 'your_password',
    'host': 'your_host',
    'database': 'your_database',
    'raise_on_warnings': True
}

def execute_select_query(query, config):
    """Connects to MySQL and executes a SELECT query."""
    connection = None
    cursor = None
    try:
        # Establish the connection
        connection = mysql.connector.connect(**config)
        cursor = connection.cursor()

        # Execute the query
        cursor.execute(query)

        # Fetch all results
        results = cursor.fetchall()

        # Get column names
        column_names = [desc[0] for desc in cursor.description]

        return column_names, results

    except mysql.connector.Error as err:
        print(f"Error: {err}")
        return None, None

    finally:
        # Close the cursor and connection
        if cursor:
            cursor.close()
        if connection and connection.is_connected():
            connection.close()
            print("MySQL connection is closed.")

# Example usage
if __name__ == "__main__":
    query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your actual query
    columns, data = execute_select_query(query, config)

    if columns and data:
        print(f"Columns: {columns}")
        for row in data:
            print(row)
    else:
        print("Query failed or returned no data.")