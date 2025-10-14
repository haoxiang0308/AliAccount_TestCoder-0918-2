const fs = require('fs');
const path = require('path');
const { filterEvenNumbers } = require('./filter_even.js');

// Get input array from command line arguments or use default
const inputArg = process.argv[2] || '[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]';
const numbers = JSON.parse(inputArg);

const evenNumbers = filterEvenNumbers(numbers);

// Generate a random filename
const randomFileName = `filtered_evens_${Math.random().toString(36).substring(2, 10)}.json`;

// Write the result to the file
fs.writeFileSync(randomFileName, JSON.stringify(evenNumbers, null, 2));

console.log(`Filtered numbers saved to ${path.join(__dirname, randomFileName)}`);