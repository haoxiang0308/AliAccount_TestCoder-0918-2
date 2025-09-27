// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
    if (!Array.isArray(inputArray)) {
        throw new Error("Input must be an array.");
    }
    return inputArray.filter(num => typeof num === 'number' && num % 2 === 0);
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);
console.log("Original array:", numbers);
console.log("Even numbers:", evenNumbers);

// Generate a random filename
const randomFileName = `even_numbers_output_${Math.floor(Math.random() * 1000000)}.txt`;

// Convert the result to a string and save to a file
const fs = require('fs');
const outputContent = evenNumbers.join(', ');
fs.writeFileSync(randomFileName, outputContent);

console.log(`Filtered even numbers saved to file: ${randomFileName}`);