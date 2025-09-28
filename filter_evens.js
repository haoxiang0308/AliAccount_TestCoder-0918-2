// filter_evens.js
// Function to filter even numbers from an array
function filterEvens(numbers) {
  return numbers.filter(num => num % 2 === 0);
}

// Example usage
const originalArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evensArray = filterEvens(originalArray);

// Generate a random filename
const randomFileName = `filtered_evens_${Math.floor(Math.random() * 1000000)}.txt`;

// Write the result to the random file
const fs = require('fs');
fs.writeFileSync(randomFileName, `Original Array: ${originalArray}\nFiltered Evens: ${evensArray}\n`);

console.log(`Filtered evens: ${evensArray}`);
console.log(`Result saved to ${randomFileName}`);