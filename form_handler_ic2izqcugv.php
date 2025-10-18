<?php
// Form Processing Script
// This script handles form submission, validates input, and saves data

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define an array to store errors
$errors = array();

// Process form only if it's a POST request
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    
    // Sanitize and validate name
    if (isset($_POST['name']) && !empty(trim($_POST['name']))) {
        $name = htmlspecialchars(trim($_POST['name']));
        if (strlen($name) < 2) {
            $errors['name'] = 'Name must be at least 2 characters long.';
        }
    } else {
        $errors['name'] = 'Name is required.';
    }
    
    // Sanitize and validate email
    if (isset($_POST['email']) && !empty(trim($_POST['email']))) {
        $email = filter_var(trim($_POST['email']), FILTER_VALIDATE_EMAIL);
        if (!$email) {
            $errors['email'] = 'Please enter a valid email address.';
        }
    } else {
        $errors['email'] = 'Email is required.';
    }
    
    // Sanitize and validate message
    if (isset($_POST['message']) && !empty(trim($_POST['message']))) {
        $message = htmlspecialchars(trim($_POST['message']));
        if (strlen($message) < 10) {
            $errors['message'] = 'Message must be at least 10 characters long.';
        }
    } else {
        $errors['message'] = 'Message is required.';
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Prepare data for saving
        $data = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        // Convert to JSON string
        $json_data = json_encode($data, JSON_PRETTY_PRINT);
        
        // Save to file (in a real application, you'd likely use a database)
        $filename = 'form_submissions.json';
        $existing_data = array();
        
        // Read existing data if file exists
        if (file_exists($filename)) {
            $existing_json = file_get_contents($filename);
            $existing_data = json_decode($existing_json, true) ?: array();
        }
        
        // Append new data
        $existing_data[] = $data;
        
        // Write back to file
        file_put_contents($filename, json_encode($existing_data, JSON_PRETTY_PRINT));
        
        // Success message
        $success = "Form submitted successfully! Thank you for your message, {$name}.";
    }
}

// Function to get form value safely
function get_form_value($field) {
    return isset($_POST[$field]) ? htmlspecialchars($_POST[$field]) : '';
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input, textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea {
            height: 100px;
            resize: vertical;
        }
        .error {
            color: red;
            font-size: 0.9em;
        }
        .success {
            color: green;
            background-color: #dff0d8;
            padding: 10px;
            border: 1px solid #d6e9c6;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        .submit-btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .submit-btn:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (isset($success)): ?>
        <div class="success"><?php echo $success; ?></div>
    <?php endif; ?>
    
    <form method="POST" action="">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo get_form_value('name'); ?>">
            <?php if (isset($errors['name'])): ?>
                <div class="error"><?php echo $errors['name']; ?></div>
            <?php endif; ?>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo get_form_value('email'); ?>">
            <?php if (isset($errors['email'])): ?>
                <div class="error"><?php echo $errors['email']; ?></div>
            <?php endif; ?>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message"><?php echo get_form_value('message'); ?></textarea>
            <?php if (isset($errors['message'])): ?>
                <div class="error"><?php echo $errors['message']; ?></div>
            <?php endif; ?>
        </div>
        
        <button type="submit" class="submit-btn">Submit</button>
    </form>
    
    <h2>Form Processing Information</h2>
    <p>This script demonstrates:</p>
    <ul>
        <li>Form validation (required fields, email format, minimum lengths)</li>
        <li>Input sanitization (using htmlspecialchars to prevent XSS)</li>
        <li>Data saving to a JSON file</li>
        <li>Error handling and user feedback</li>
        <li>Safe retrieval of form values for repopulating the form</li>
    </ul>
</body>
</html>