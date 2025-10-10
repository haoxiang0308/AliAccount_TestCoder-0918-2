<?php
// This is a template for connecting to a MySQL database using PHP.
// Replace the variables below with your actual database credentials.
\$servername = "localhost";
\$username = "your_username";
\$password = "your_password";
\$dbname = "your_database_name";

// Create connection
\$conn = new mysqli(\$servername, \$username, \$password, \$dbname);

// Check connection
if (\$conn->connect_error) {
  die("Connection failed: " . \$conn->connect_error);
}
echo "Connected successfully";

// Remember to close the connection when done
// \$conn->close();
?>