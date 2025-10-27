<?php
// PHP script to handle form processing
// This script demonstrates form processing with validation and sanitization

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define a function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted via POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    $isValid = true;

    // Validate and sanitize name
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $isValid = false;
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $isValid = false;
        }
    }

    // Validate and sanitize email
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $isValid = false;
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $isValid = false;
        }
    }

    // Validate and sanitize message
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
        $isValid = false;
    } else {
        $message = sanitizeInput($_POST["message"]);
    }

    // If all validations pass, process the data
    if ($isValid) {
        // In a real application, you would save to database or file
        // For this example, we'll just display a success message
        echo "<h2>Form Submission Successful</h2>";
        echo "<p><strong>Name:</strong> " . $name . "</p>";
        echo "<p><strong>Email:</strong> " . $email . "</p>";
        echo "<p><strong>Message:</strong> " . $message . "</p>";
        
        // Optional: Save to file
        $data = "Name: $name\nEmail: $email\nMessage: $message\n" . 
                "Submitted at: " . date('Y-m-d H:i:s') . "\n---\n";
        file_put_contents("form_submissions.txt", $data, FILE_APPEND | LOCK_EX);
        
        echo "<p>Your form has been successfully processed!</p>";
    } else {
        // Display errors and return to form
        displayForm($name, $email, $message, $nameErr, $emailErr, $messageErr);
    }
} else {
    // Display the form initially
    displayForm();
}

// Function to display the HTML form
function displayForm($name = "", $email = "", $message = "", $nameErr = "", $emailErr = "", $messageErr = "") {
    echo '
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Form Handler</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .error { color: red; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            input[type="submit"] { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; cursor: pointer; }
            input[type="submit"]:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="' . htmlspecialchars($_SERVER["PHP_SELF"]) . '">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="' . $name . '">
                <span class="error">' . $nameErr . '</span>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="' . $email . '">
                <span class="error">' . $emailErr . '</span>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5">' . $message . '</textarea>
                <span class="error">' . $messageErr . '</span>
            </div>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>';
}
?>