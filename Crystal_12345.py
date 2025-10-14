class Crystal:
    """
    A class to manage a queue of items.
    """

    def __init__(self):
        """
        Initializes an empty queue.
        """
        self._queue = []

    def add(self, item):
        """
        Adds an item to the back of the queue.

        Args:
            item: The item to add.
        """
        self._queue.append(item)

    def remove(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item that was at the front of the queue, or None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue.pop(0)
        return None

    def is_empty(self):
        """
        Checks if the queue is empty.

        Returns:
            True if the queue is empty, False otherwise.
        """
        return len(self._queue) == 0

    def size(self):
        """
        Returns the number of items in the queue.

        Returns:
            The size of the queue.
        """
        return len(self._queue)

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.

        Returns:
            The item that is at the front of the queue, or None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue[0]
        return None


# Example usage:
if __name__ == "__main__":
    crystal = Crystal()
    crystal.add("First")
    crystal.add("Second")
    print(crystal.peek())  # Output: First
    print(crystal.remove()) # Output: First
    print(crystal.size())  # Output: 1