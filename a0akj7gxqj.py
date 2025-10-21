import mysql.connector
from mysql.connector import Error

def execute_select_query():
    """
    Executes a SELECT query on MySQL database
    """
    connection = None
    try:
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host='localhost',  # Change to your MySQL host
            database='your_database',  # Change to your database name
            user='your_username',  # Change to your MySQL username
            password='your_password'  # Change to your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - modify as needed
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print("Records from the table:")
            for row in records:
                print(row)
                
            # Also print column names
            column_names = [desc[0] for desc in cursor.description]
            print("Column names:", column_names)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_select_query()