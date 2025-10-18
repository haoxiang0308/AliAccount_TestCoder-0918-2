// Замыкание для фильтрации списка
filterClosure = { list, condition -> list.findAll(condition) }

// Пример использования:
numbers = [1, 3, 7, 2, 9, 4, 10, 6, 8, 12, 15]
evenNumbers = filterClosure(numbers) { it % 2 == 0 }
positiveNumbers = filterClosure(numbers) { it > 0 }
println "Original list: ${numbers}"
println "Even numbers: ${evenNumbers}"
println "Positive numbers: ${positiveNumbers}"
