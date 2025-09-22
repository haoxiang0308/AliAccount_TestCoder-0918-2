class Crystal:
    """
    Класс для управления очередью (FIFO - First In, First Out).
    """

    def __init__(self):
        """Инициализирует пустую очередь."""
        self._items = []

    def enqueue(self, item):
        """
        Добавляет элемент в конец очереди.

        Args:
            item: Элемент для добавления в очередь.
        """
        self._items.append(item)

    def dequeue(self):
        """
        Удаляет и возвращает элемент из начала очереди.

        Returns:
            Элемент, который был первым добавлен в очередь.

        Raises:
            IndexError: Если очередь пуста.
        """
        if self.is_empty():
            raise IndexError("Невозможно извлечь элемент из пустой очереди.")
        return self._items.pop(0)

    def is_empty(self):
        """
        Проверяет, пуста ли очередь.

        Returns:
            True, если очередь пуста, иначе False.
        """
        return len(self._items) == 0

    def size(self):
        """
        Возвращает количество элементов в очереди.

        Returns:
            Целое число, представляющее количество элементов в очереди.
        """
        return len(self._items)

    def peek(self):
        """
        Возвращает элемент из начала очереди, не удаляя его.

        Returns:
            Элемент, который находится в начале очереди.

        Raises:
            IndexError: Если очередь пуста.
        """
        if self.is_empty():
            raise IndexError("Невозможно посмотреть элемент в пустой очереди.")
        return self._items[0]

    def __str__(self):
        """
        Возвращает строковое представление очереди.

        Returns:
            Строка, представляющая текущее состояние очереди.
        """
        return f"Crystal Queue: {self._items}"


# Пример использования класса Crystal
if __name__ == "__main__":
    # Создаем экземпляр очереди
    q = Crystal()

    # Проверяем, пуста ли очередь
    print(f"Очередь пуста? {q.is_empty()}")  # True

    # Добавляем элементы
    q.enqueue("Первый")
    q.enqueue("Второй")
    q.enqueue(3)
    print(q)  # Crystal Queue: ['Первый', 'Второй', 3]

    # Проверяем размер
    print(f"Размер очереди: {q.size()}")  # 3

    # Смотрим первый элемент
    print(f"Первый элемент: {q.peek()}")  # Первый

    # Извлекаем элементы
    print(f"Извлечен: {q.dequeue()}")  # Первый
    print(f"Извлечен: {q.dequeue()}")  # Второй
    print(q)  # Crystal Queue: [3]

    # Проверяем размер после извлечения
    print(f"Размер очереди: {q.size()}")  # 1

    # Извлекаем последний элемент
    print(f"Извлечен: {q.dequeue()}")  # 3
    print(f"Очередь пуста? {q.is_empty()}")  # True

    # Попытка извлечь из пустой очереди вызовет ошибку
    # q.dequeue() # Раскомментируйте для проверки ошибки IndexError