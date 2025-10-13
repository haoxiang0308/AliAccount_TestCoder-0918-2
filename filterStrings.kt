fun filterStrings(inputList: MutableList<String>): List<String> {
    // Пример фильтрации: строки длиной больше 3 символов
    return inputList.filter { it.length > 3 }
}

fun main() {
    val strings = mutableListOf("hi", "hello", "cat", "kotlin", "a", "world")
    val filtered = filterStrings(strings)
    println(filtered) // Выведет: [hello, kotlin, world]
}