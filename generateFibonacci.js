const { v4: uuidv4 } = require('uuid');

function generateFibonacci(n) {
  if (n <= 0) {
    return [];
  } else if (n === 1) {
    return [0];
  } else if (n === 2) {
    return [0, 1];
  }

  const sequence = [0, 1];
  for (let i = 2; i < n; i++) {
    const next = sequence[i - 1] + sequence[i - 2];
    sequence.push(next);
  }
  return sequence;
}

// Generate a random filename using uuid
const randomFileName = `/workspace/fibonacci_${uuidv4()}.js`;

// Create the content for the new file
const fileContent = `// Fibonacci sequence up to \${n} terms
function fibonacciSequence(n) {
  if (n <= 0) {
    return [];
  } else if (n === 1) {
    return [0];
  } else if (n === 2) {
    return [0, 1];
  }

  const sequence = [0, 1];
  for (let i = 2; i < n; i++) {
    const next = sequence[i - 1] + sequence[i - 2];
    sequence.push(next);
  }
  return sequence;
}

// Example usage:
// console.log(fibonacciSequence(10)); // [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]

module.exports = fibonacciSequence;
`;

// Write the content to the randomly named file
const fs = require('fs');
fs.writeFileSync(randomFileName, fileContent);

console.log("Fibonacci function generated and saved to " + randomFileName);
console.log(generateFibonacci(10)); // Example usage