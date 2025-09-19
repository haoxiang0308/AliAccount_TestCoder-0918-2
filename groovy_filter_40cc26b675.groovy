// Groovy script with a closure for filtering a list
// This closure filters even numbers from a list

def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println "Original list: ${numbers}"

// Define a closure for filtering even numbers
def isEven = { it % 2 == 0 }

// Filter the list using the closure
def evenNumbers = numbers.findAll(isEven)
println "Filtered list (even numbers): ${evenNumbers}"

// Another example with strings
def words = ["apple", "banana", "cherry", "date", "elderberry"]
println "\nOriginal words: ${words}"

// Closure to filter words with more than 5 characters
def longWords = { it.length() > 5 }
def filteredWords = words.findAll(longWords)
println "Words with more than 5 characters: ${filteredWords}"