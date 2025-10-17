#!/usr/bin/env groovy

// Create a list of items
def items = ["Groovy", "Java", "Python", "JavaScript", "Kotlin"]

// Print header
println "Iterating over the list:"

// Iterate over the list and print each item
for (item in items) {
    println item
}

println "\nUsing each method:"
items.each { item ->
    println "Item: ${item}"
}