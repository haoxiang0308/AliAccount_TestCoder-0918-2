<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and processes data
 */

// Generate a random filename for this script
$random_filename = 'form_handler_' . time() . '_' . rand(1000, 9999) . '.php';
$script_path = __DIR__ . '/' . $random_filename;

// If form is submitted via POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    $errors = [];
    
    // Example: Process common form fields
    if (isset($_POST['name'])) {
        $name = trim($_POST['name']);
        if (empty($name)) {
            $errors[] = "Name is required";
        } else {
            $formData['name'] = htmlspecialchars($name, ENT_QUOTES, 'UTF-8');
        }
    }
    
    if (isset($_POST['email'])) {
        $email = trim($_POST['email']);
        if (empty($email)) {
            $errors[] = "Email is required";
        } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors[] = "Invalid email format";
        } else {
            $formData['email'] = htmlspecialchars($email, ENT_QUOTES, 'UTF-8');
        }
    }
    
    if (isset($_POST['message'])) {
        $message = trim($_POST['message']);
        if (empty($message)) {
            $errors[] = "Message is required";
        } else {
            $formData['message'] = htmlspecialchars($message, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // Example: Save to file, database, or send email
        $timestamp = date('Y-m-d H:i:s');
        $log_entry = "Form submission at {$timestamp}: " . json_encode($formData) . "\n";
        
        // Write to log file
        file_put_contents('form_submissions.log', $log_entry, FILE_APPEND | LOCK_EX);
        
        // Success response
        $success_message = "Form submitted successfully!";
    }
}

// Function to generate a CSRF token for security
function generateCSRFToken() {
    if (session_status() == PHP_SESSION_NONE) {
        session_start();
    }
    
    if (empty($_SESSION['csrf_token'])) {
        $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    }
    
    return $_SESSION['csrf_token'];
}

// Validate CSRF token
function validateCSRFToken($token) {
    if (session_status() == PHP_SESSION_NONE) {
        session_start();
    }
    
    return isset($_SESSION['csrf_token']) && hash_equals($_SESSION['csrf_token'], $token);
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .error { color: red; margin-top: 5px; }
        .success { color: green; margin-top: 10px; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (isset($success_message)): ?>
        <div class="success"><?php echo $success_message; ?></div>
    <?php endif; ?>
    
    <?php if (!empty($errors)): ?>
        <div class="error">
            <ul>
                <?php foreach ($errors as $error): ?>
                    <li><?php echo htmlspecialchars($error, ENT_QUOTES, 'UTF-8'); ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <form method="POST" action="">
        <input type="hidden" name="csrf_token" value="<?php echo generateCSRFToken(); ?>">
        
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? htmlspecialchars($_POST['name'], ENT_QUOTES, 'UTF-8') : ''; ?>">
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email'], ENT_QUOTES, 'UTF-8') : ''; ?>">
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5"><?php echo isset($_POST['message']) ? htmlspecialchars($_POST['message'], ENT_QUOTES, 'UTF-8') : ''; ?></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
    
    <p><small>Form handler script saved as: <?php echo $random_filename; ?></small></p>
</body>
</html>