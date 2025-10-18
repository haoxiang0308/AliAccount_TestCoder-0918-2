// Замыкание Groovy для фильтрации строк по длине
filterByLength = { stringList, minLength -> 
    stringList.findAll { it.length >= minLength }
}

// Замыкание Groovy для фильтрации чисел в диапазоне
filterByRange = { numberList, min, max ->
    numberList.findAll { it >= min && it <= max }
}

// Пример использования:
words = ["hello", "hi", "Groovy", "script", "AI", "programming"]
longWords = filterByLength(words, 5)
println "Words with length >= 5: ${longWords}"

numbers = [1, 5, 12, 3, 8, 15, 7, 20, 2, 10]
rangeNumbers = filterByRange(numbers, 5, 10)
println "Numbers in range [5, 10]: ${rangeNumbers}"
