// Groovy closure to manipulate collections
def processCollection = { collection ->
    // Example: filter even numbers, square them, and return the result
    return collection.findAll { it % 2 == 0 }
                   .collect { it * it }
}

// Example usage
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def result = processCollection(numbers)
println "Original: ${numbers}"
println "Processed (even numbers squared): ${result}"

// Another example: closure that takes a condition and transformation
def conditionalTransform = { condition, transform, collection ->
    return collection.findAll(condition).collect(transform)
}

// Example usage of the more flexible closure
def strings = ["apple", "banana", "cherry", "date", "elderberry"]
def longWordsUpper = conditionalTransform(
    { it.length() > 5 },  // condition: word length > 5
    { it.toUpperCase() }, // transformation: to uppercase
    strings
)
println "Original strings: ${strings}"
println "Long words in uppercase: ${longWordsUpper}"