class Crystal:
    """
    A simple queue management class.
    """

    def __init__(self):
        self._queue = []

    def add_to_queue(self, item):
        """
        Adds an item to the end of the queue.
        """
        self._queue.append(item)

    def remove_from_queue(self):
        """
        Removes and returns the item from the front of the queue.
        Returns None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue.pop(0)
        return None

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.
        Returns None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue[0]
        return None

    def is_empty(self):
        """
        Checks if the queue is empty.
        """
        return len(self._queue) == 0

    def size(self):
        """
        Returns the number of items in the queue.
        """
        return len(self._queue)


# Example usage:
if __name__ == "__main__":
    queue_manager = Crystal()

    queue_manager.add_to_queue("Task 1")
    queue_manager.add_to_queue("Task 2")
    queue_manager.add_to_queue("Task 3")

    print(f"Queue size: {queue_manager.size()}")
    print(f"Front item: {queue_manager.peek()}")
    print(f"Removed item: {queue_manager.remove_from_queue()}")
    print(f"Queue size after removal: {queue_manager.size()}")
    print(f"Is queue empty? {queue_manager.is_empty()}")