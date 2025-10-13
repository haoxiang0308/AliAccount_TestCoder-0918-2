// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
  return inputArray.filter(num => num % 2 === 0);
}

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);
console.log("Original array:", numbers);
console.log("Even numbers:", evenNumbers);

// Generate a random filename
const randomFileName = `even_numbers_${Math.floor(Math.random() * 10000)}.js`;

// Prepare content to write to the file
const fileContent = `// This file contains the result of filtering even numbers.\nconst originalArray = ${JSON.stringify(numbers)};\nconst filteredEvenNumbers = ${JSON.stringify(evenNumbers)};\nconsole.log("Filtered even numbers:", filteredEvenNumbers);\n`;

// Write the content to the random-named file
// Since we are in a Node.js environment, we use the 'fs' module.
const fs = require('fs');
fs.writeFileSync(randomFileName, fileContent);

console.log(`Results saved to ${randomFileName}`);