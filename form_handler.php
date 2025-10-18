<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }
    
    // Generate random filename for saving form data
    $randomFilename = '/workspace/' . generateRandomFilename('txt');
    
    // Prepare data to save
    $output = "Form Submission Data:\n";
    $output .= "Submitted on: " . date('Y-m-d H:i:s') . "\n";
    $output .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        $output .= "$field: $value\n";
    }
    
    $output .= "\n";
    
    // Save form data to file with random name
    if (file_put_contents($randomFilename, $output)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Your data has been saved to: <strong>" . basename($randomFilename) . "</strong></p>";
        
        // Show saved data
        echo "<h3>Saved Data:</h3>";
        echo "<pre>" . htmlspecialchars($output) . "</pre>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not save data to file.</p>";
    }
} else {
    // Display a simple form for testing
    echo '<!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            form { max-width: 500px; }
            label { display: block; margin-top: 15px; }
            input, textarea { width: 100%; padding: 8px; margin-top: 5px; }
            input[type="submit"] { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; cursor: pointer; margin-top: 20px; }
            input[type="submit"]:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Form Processing Example</h1>
        <form method="POST" action="">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="4"></textarea>
            
            <input type="submit" value="Submit Form">
        </form>
    </body>
    </html>';
}
?>