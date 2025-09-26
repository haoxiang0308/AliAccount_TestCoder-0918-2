// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
    if (!Array.isArray(inputArray)) {
        throw new Error("Input must be an array.");
    }
    return inputArray.filter(num => {
        // Check if the element is a number and is even
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            console.warn(`Non-integer number or non-number value ${num} encountered, skipping.`);
            return false;
        }
        return num % 2 === 0;
    });
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 2.5, "11", 12];
const evenNumbers = filterEvenNumbers(numbers);
console.log("Original array:", numbers);
console.log("Filtered even numbers:", evenNumbers);

// Generate a random filename
const randomFileName = `filtered_evens_${Date.now()}_${Math.floor(Math.random() * 10000)}.js`;

// Write the result to the random file
const fs = require('fs');
const fileContent = `// Filtered even numbers generated at ${new Date().toISOString()}\nconst evenNumbers = ${JSON.stringify(evenNumbers)};\nconsole.log(evenNumbers);\n`;
fs.writeFileSync(randomFileName, fileContent);

console.log(`Filtered numbers saved to ${randomFileName}`);
