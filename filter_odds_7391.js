/**
 * Filters out even numbers from an array, returning a new array containing only the odd numbers.
 * @param {number[]} numbers - The array of numbers to filter.
 * @returns {number[]} A new array containing only the odd numbers from the input.
 */
function filterOdds(numbers) {
    return numbers.filter(num => num % 2 !== 0);
}

// Example usage:
const myNumbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const oddNumbers = filterOdds(myNumbers);
console.log(oddNumbers); // Output: [1, 3, 5, 7, 9]