// Groovy closure for filtering a list
def filterList = { inputList, filterCondition ->
    return inputList.findAll(filterCondition)
}

// Example usage:
def sampleList = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def filteredList = filterList(sampleList) { number -> number > 5 }
println "Original list: ${sampleList}"
println "Filtered list (numbers > 5): ${filteredList}"

// Another example with strings
def words = ["hello", "world", "groovy", "closure", "filter"]
def longWords = filterList(words) { word -> word.length() > 5 }
println "Words with length > 5: ${longWords}"