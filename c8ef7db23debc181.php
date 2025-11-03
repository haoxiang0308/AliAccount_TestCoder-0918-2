<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Generate a random filename for the output
$random_filename = 'form_data_' . uniqid() . '.txt';

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $form_data = [];
    
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $form_data[$key] = implode(', ', $value);
        } else {
            $form_data[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Format data for saving
    $output = "Form Submission - " . date('Y-m-d H:i:s') . "\n";
    $output .= str_repeat("-", 40) . "\n";
    
    foreach ($form_data as $field => $value) {
        $output .= "$field: $value\n";
    }
    
    $output .= "\n";
    
    // Save form data to file with random name
    if (file_put_contents($random_filename, $output, FILE_APPEND | LOCK_EX)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to: <strong>$random_filename</strong></p>";
        echo "<h3>Submitted Data:</h3>";
        echo "<pre>" . htmlspecialchars($output) . "</pre>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not write to file: $random_filename</p>";
    }
} else {
    // Display a sample form for testing
    echo <<<HTML
    <h2>Sample Form</h2>
    <form method="POST" action="">
        <p>
            <label for="name">Name:</label><br>
            <input type="text" id="name" name="name" required>
        </p>
        <p>
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" required>
        </p>
        <p>
            <label for="message">Message:</label><br>
            <textarea id="message" name="message" rows="4" cols="50"></textarea>
        </p>
        <p>
            <input type="submit" value="Submit">
        </p>
    </form>
HTML;
}
?>