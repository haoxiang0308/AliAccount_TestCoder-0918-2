<?php
// Form processing script with random filename

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define a function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST["name"]) ? sanitizeInput($_POST["name"]) : "";
    $email = isset($_POST["email"]) ? sanitizeInput($_POST["email"]) : "";
    $message = isset($_POST["message"]) ? sanitizeInput($_POST["message"]) : "";
    
    // Validation
    $errors = array();
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } else if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // In a real application, you would save to database or send email here
        // For this example, we'll just save to a text file
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date("Y-m-d H:i:s") . "\n";
        $data .= "--------------------------\n";
        
        // Save form data to a file
        file_put_contents("form_submissions.txt", $data, FILE_APPEND | LOCK_EX);
        
        // Success message
        $success_message = "Thank you for your message, " . $name . "! We'll contact you soon.";
    }
} else {
    // If not POST, initialize variables
    $name = $email = $message = "";
    $errors = array();
}

// Display the form and results
?>
<!DOCTYPE html>
<html>
<head>
    <title>Form Processing Example</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .error { color: red; }
        .success { color: green; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input, textarea { width: 300px; padding: 8px; }
        .submit-btn { background: #007cba; color: white; padding: 10px 20px; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <h2>Contact Form</h2>
    
    <?php
    // Display errors if any
    if (!empty($errors)) {
        echo "<div class='error'>";
        foreach ($errors as $error) {
            echo "<p>" . $error . "</p>";
        }
        echo "</div>";
    }
    
    // Display success message if form was submitted successfully
    if (isset($success_message)) {
        echo "<div class='success'><p>" . $success_message . "</p></div>";
    }
    ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo $name; ?>">
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo $email; ?>">
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5" cols="40"><?php echo $message; ?></textarea>
        </div>
        
        <input type="submit" name="submit" value="Submit" class="submit-btn">
    </form>
</body>
</html>