/**
 * Generates the Fibonacci sequence up to n terms.
 * @param {number} n - The number of terms in the sequence.
 * @returns {number[]} An array containing the Fibonacci sequence.
 */
function fibonacci(n) {
  if (n <= 0) {
    return [];
  } else if (n === 1) {
    return [0];
  }

  const sequence = [0, 1];
  for (let i = 2; i < n; i++) {
    sequence[i] = sequence[i - 1] + sequence[i - 2];
  }
  return sequence;
}

// Example usage:
const numTerms = 10;
const fibSequence = fibonacci(numTerms);
console.log(`Fibonacci sequence up to ${numTerms} terms:`, fibSequence);
