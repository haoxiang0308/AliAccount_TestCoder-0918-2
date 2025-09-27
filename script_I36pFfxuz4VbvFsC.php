<?php

// Database configuration
\$servername = "localhost"; // or your server address
\$username = "your_username";
\$password = "your_password";
\$dbname = "your_database_name";

try {
    // Create a new PDO instance
    \$conn = new PDO("mysql:host=\$servername;dbname=\$dbname", \$username, \$password);
    
    // Set the PDO error mode to exception
    \$conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "Connected successfully to the database!";
    
    // Perform your database operations here
    // For example, fetching data:
    /*
    \$stmt = \$conn->prepare("SELECT * FROM your_table_name");
    \$stmt->execute();
    \$results = \$stmt->fetchAll(PDO::FETCH_ASSOC);
    print_r(\$results);
    */

} catch(PDOException \$e) {
    echo "Connection failed: " . \$e->getMessage();
}

// Close the connection (optional, as it closes automatically at the end of the script)
// \$conn = null;

?>