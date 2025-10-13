const { filterEvenNumbers } = require('./filter_even.js');
const fs = require('fs');

// Example array
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);

// Generate a random filename
const randomFileName = `filtered_evens_${Math.floor(Math.random() * 10000)}.txt`;
console.log('Random file name:', randomFileName);

// Write the result to the file
fs.writeFileSync(randomFileName, JSON.stringify(evenNumbers, null, 2));
console.log('Filtered even numbers written to', randomFileName);
