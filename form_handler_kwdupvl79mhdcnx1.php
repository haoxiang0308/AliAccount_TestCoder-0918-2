<?php
// PHP script to handle form processing
// This script demonstrates form processing with validation and sanitization

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define a function to sanitize input data
function sanitizeInput() {
     = trim();
     = stripslashes();
     = htmlspecialchars();
    return ;
}

// Check if the form was submitted via POST
if (["REQUEST_METHOD"] == "POST") {
    // Process form data
     =  =  = "";
     =  =  = "";
     = true;

    // Validate and sanitize name
    if (empty(["name"])) {
         = "Name is required";
         = false;
    } else {
         = sanitizeInput(["name"]);
        // Check if name only contains letters and whitespace
             = "Only letters and white space allowed";
             = false;
        }
    }

    // Validate and sanitize email
    if (empty(["email"])) {
         = "Email is required";
         = false;
    } else {
         = sanitizeInput(["email"]);
        // Check if email is well-formed
             = "Invalid email format";
             = false;
        }
    }

    // Validate and sanitize message
    if (empty(["message"])) {
         = "Message is required";
         = false;
    } else {
         = sanitizeInput(["message"]);
    }

    // If all validations pass, process the data
    if () {
        // In a real application, you would save to database or file
        // For this example, we'll just display a success message
        echo "<h2>Form Submission Successful</h2>";
        echo "<p><strong>Name:</strong> " .  . "</p>";
        echo "<p><strong>Email:</strong> " .  . "</p>";
        echo "<p><strong>Message:</strong> " .  . "</p>";
        
        // Optional: Save to file
         = "Name: 
Email: 
Message: 
" . 
                "Submitted at: " . date('Y-m-d H:i:s') . "
---
";
        file_put_contents("form_submissions.txt", , FILE_APPEND | LOCK_EX);
        
    } else {
        // Display errors and return to form
        displayForm(, , , , , );
    }
} else {
    // Display the form initially
    displayForm();
}

// Function to display the HTML form
function displayForm( = "",  = "",  = "",  = "",  = "",  = "") {
    echo '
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
        <form method="post" action="' . htmlspecialchars(["PHP_SELF"]) . '">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="' .  . '">
                <span class="error">' .  . '</span>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="' .  . '">
                <span class="error">' .  . '</span>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5">' .  . '</textarea>
                <span class="error">' .  . '</span>
            </div>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>';
}
?>
