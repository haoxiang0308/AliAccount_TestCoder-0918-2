import mysql.connector
import uuid

# Generate a random filename
random_filename = f"query_result_{uuid.uuid4().hex}.txt"

# Database connection details (replace with your own)
config = {
    'user': 'your_username',
    'password': 'your_password',
    'host': 'localhost',
    'database': 'your_database',
    'raise_on_warnings': True
}

# Establish the connection
cnx = mysql.connector.connect(**config)
cursor = cnx.cursor()

# Execute the SELECT query
query = "SELECT * FROM your_table LIMIT 5;"
cursor.execute(query)

# Fetch the results
rows = cursor.fetchall()

# Write results to the randomly named file
with open(random_filename, 'w') as f:
    for row in rows:
        f.write(str(row) + '\\n')

# Close connections
cursor.close()
cnx.close()

print(f"Query results saved to {random_filename}")