fun filterStrings(inputList: List<String>, predicate: (String) -> Boolean): List<String> {
    return inputList.filter(predicate)
}

fun main() {
    val strings = listOf("hello", "world", "kotlin", "programming", "fun")
    val filtered = filterStrings(strings) { it.length > 5 }
    println(filtered) // Output: [kotlin, programming]
}