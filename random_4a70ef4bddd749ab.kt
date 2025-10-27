fun filterStrings(list: List<String>, predicate: (String) -> Boolean): List<String> {
    return list.filter(predicate)
}

// Example usage:
fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that have length greater than 5
    val filtered = filterStrings(strings) { it.length > 5 }
    println("Filtered strings (length > 5): $filtered")
    
    // Filter strings that start with 'a' or 'b'
    val filtered2 = filterStrings(strings) { it.startsWith('a') || it.startsWith('b') }
    println("Filtered strings (start with 'a' or 'b'): $filtered2")
}