function filterEvenNumbers(arr) {
  return arr.filter(num => num % 2 === 0);
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);
console.log(evenNumbers); // Output: [2, 4, 6, 8, 10]

// Generate a random filename
const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.txt`;

// Save the result to the file
// Note: Actual file writing would require Node.js 'fs' module or browser-specific APIs
console.log(`Filtered even numbers: ${evenNumbers}`);
console.log(`(Would save to file: ${randomFileName})`);
