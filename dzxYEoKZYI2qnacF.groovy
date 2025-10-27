#!/usr/bin/env groovy

// Замыкание для фильтрации списка
def filterClosure = { list, predicate ->
    list.findAll(predicate)
}

// Экспорт замыкания (опционально, для демонстрации)
return filterClosure