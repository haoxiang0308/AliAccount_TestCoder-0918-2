// Groovy script demonstrating a closure for filtering lists
// File: rrPTInIgJW.groovy

// Define a list of numbers
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Create a closure to filter even numbers
def isEven = { it % 2 == 0 }

// Use the closure to filter the list
def evenNumbers = numbers.findAll(isEven)

// Print results
println "Original list: $numbers"
println "Even numbers: $evenNumbers"

// Another example with strings
def words = ["apple", "banana", "cherry", "date", "elderberry"]

// Closure to filter words longer than 5 characters
def isLongWord = { it.length() > 5 }

// Filter the words
def longWords = words.findAll(isLongWord)

// Print results
println "\nOriginal words: $words"
println "Long words: $longWords"

// Example of inline closure
def shortWords = words.findAll { it.length() < 5 }
println "Short words: $shortWords"