import random
import string
import os

def generate_random_filename(extension='php'):
    """Generate a random filename with the specified extension"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.{extension}"

def create_php_form_handler():
    """Create the PHP form handler script"""
    php_code = '''<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and processes data
 */

// Function to generate a random filename
function generateRandomFilename($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? trim($_POST['name']) : '';
    $email = isset($_POST['email']) ? trim($_POST['email']) : '';
    $message = isset($_POST['message']) ? trim($_POST['message']) : '';
    
    // Basic validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // In a real application, you would save to database or file
        $formData = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Save form data to a file (in real app, use database)
        $dataFile = 'form_submissions.json';
        $existingData = [];
        
        if (file_exists($dataFile)) {
            $existingData = json_decode(file_get_contents($dataFile), true) ?: [];
        }
        
        $existingData[] = $formData;
        file_put_contents($dataFile, json_encode($existingData, JSON_PRETTY_PRINT));
        
        // Generate random filename for this script
        $randomFilename = generateRandomFilename();
        
        // Copy this script with random filename
        copy(__FILE__, $randomFilename);
        
        // Success response
        $successMessage = "Form submitted successfully! Script saved with random filename: " . $randomFilename;
    }
}

// Generate a sample form if no POST data
if ($_SERVER['REQUEST_METHOD'] !== 'POST' || !empty($errors)) {
?>
<!DOCTYPE html>
<html>
<head>
    <title>Form Processing Example</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
        .error { color: red; margin: 10px 0; }
        .success { color: green; margin: 10px 0; }
        form { margin-top: 20px; }
        input, textarea { width: 100%; padding: 10px; margin: 5px 0; }
        input[type="submit"] { background: #007cba; color: white; border: none; cursor: pointer; }
        input[type="submit"]:hover { background: #005a87; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (!empty($errors)): ?>
        <div class="error">
            <ul>
            <?php foreach ($errors as $error): ?>
                <li><?php echo htmlspecialchars($error); ?></li>
            <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if (isset($successMessage)): ?>
        <div class="success"><?php echo htmlspecialchars($successMessage); ?></div>
    <?php endif; ?>
    
    <form method="post" action="">
        <label for="name">Name:</label>
        <input type="text" id="name" name="name" value="<?php echo isset($name) ? htmlspecialchars($name) : ''; ?>">
        
        <label for="email">Email:</label>
        <input type="email" id="email" name="email" value="<?php echo isset($email) ? htmlspecialchars($email) : ''; ?>">
        
        <label for="message">Message:</label>
        <textarea id="message" name="message" rows="5"><?php echo isset($message) ? htmlspecialchars($message) : ''; ?></textarea>
        
        <input type="submit" value="Submit">
    </form>
</body>
</html>
<?php
}
?>
'''

    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the PHP code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(php_code)
    
    print(f"PHP form handler script created with random filename: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_php_form_handler()
    print(f"File saved as: {created_file}")