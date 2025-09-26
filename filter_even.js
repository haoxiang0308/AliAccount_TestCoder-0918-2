// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
    return inputArray.filter(num => num % 2 === 0);
}

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);

console.log("Original array:", numbers);
console.log("Filtered even numbers:", evenNumbers);

// Generate a random filename
const randomFileName = `even_numbers_output_${Math.floor(Math.random() * 10000)}.txt`;

// Convert the result to a string and save it (simulated here by printing the filename)
console.log(`Filtered numbers would be saved to: \${randomFileName}`);
// In a real Node.js environment, you would use fs.writeFileSync(randomFileName, evenNumbers.join(', '));