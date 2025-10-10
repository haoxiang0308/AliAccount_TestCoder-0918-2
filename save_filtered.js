const fs = require('fs');
const path = require('path');
const { filterEvenNumbers } = require('./filter_even.js');

const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);

// Generate a random filename
const randomFileName = `filtered_evens_${Math.floor(Math.random() * 1000000)}.json`;
const fullPath = path.join(__dirname, randomFileName);

fs.writeFileSync(fullPath, JSON.stringify(evenNumbers, null, 2));
console.log('Filtered even numbers saved to ' + fullPath);
