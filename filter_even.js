// Function to filter even numbers from an array
function filterEvenNumbers(inputArray) {
  // Check if the input is an array
  if (!Array.isArray(inputArray)) {
    throw new Error("Input must be an array.");
  }

  // Filter the array to include only even numbers
  const evenNumbers = inputArray.filter(num => {
    // Check if the element is a number and is even
    if (typeof num !== 'number' || !Number.isInteger(num)) {
      console.warn(`Skipping non-integer value: ${num}`);
      return false;
    }
    return num % 2 === 0;
  });

  return evenNumbers;
}

// Example usage
const mixedArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, "hello", 11.5, 12];
const evenNums = filterEvenNumbers(mixedArray);
console.log("Original array:", mixedArray);
console.log("Filtered even numbers:", evenNums);

// Export the function if using a module system (e.g., Node.js)
if (typeof module !== 'undefined' && module.exports) {
  module.exports = { filterEvenNumbers };
}
