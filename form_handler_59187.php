<?php
// Form processing script
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validation
    $errors = [];
    if (empty($name)) {
        $errors[] = 'Name is required';
    }
    if (empty($email)) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format';
    }
    
    if (empty($errors)) {
        // Save form data to file or database
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Write to a log file
        file_put_contents('form_submissions.json', json_encode($data) . "\n", FILE_APPEND | LOCK_EX);
        
        $success = 'Form submitted successfully!';
    }
}

// HTML form
?>
<!DOCTYPE html>
<html>
<head>
    <title>Form Handler</title>
</head>
<body>
    <h2>Contact Form</h2>
    <?php if (isset($errors) && !empty($errors)): ?>
        <div style="color: red;">
            <ul>
                <?php foreach ($errors as $error): ?>
                    <li><?php echo $error; ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if (isset($success)): ?>
        <div style="color: green;"><?php echo $success; ?></div>
    <?php endif; ?>
    
    <form method="post" action="">
        <div>
            <label for="name">Name:</label><br>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? $name : ''; ?>">
        </div>
        <div>
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? $email : ''; ?>">
        </div>
        <div>
            <label for="message">Message:</label><br>
            <textarea id="message" name="message"><?php echo isset($_POST['message']) ? $message : ''; ?></textarea>
        </div>
        <div>
            <input type="submit" value="Submit">
        </div>
    </form>
</body>
</html>