"""
A class to manage a queue using a list as the underlying data structure.
This class provides standard queue operations like enqueue, dequeue, peek, and size checking.
"""


class Crystal:
    """
    A queue management class named Crystal.
    """

    def __init__(self):
        """
        Initializes an empty queue.
        """
        self._queue = []

    def enqueue(self, item):
        """
        Adds an item to the back of the queue.

        Args:
            item: The item to be added to the queue.
        """
        self._queue.append(item)

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item that was at the front of the queue.

        Raises:
            IndexError: If the queue is empty when attempting to dequeue.
        """
        if self.is_empty():
            raise IndexError("dequeue from an empty queue")
        return self._queue.pop(0)

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.

        Returns:
            The item that is at the front of the queue.

        Raises:
            IndexError: If the queue is empty when attempting to peek.
        """
        if self.is_empty():
            raise IndexError("peek at an empty queue")
        return self._queue[0]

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
            The size of the queue as an integer.
        """
        return len(self._queue)


# Example usage:
if __name__ == "__main__":
    # Create a new Crystal queue
    my_crystal = Crystal()

    # Add items
    my_crystal.enqueue("First")
    my_crystal.enqueue("Second")
    my_crystal.enqueue("Third")

    print(f"Queue size: {my_crystal.size()}")  # Output: 3
    print(f"Front item: {my_crystal.peek()}")  # Output: "First"

    # Remove an item
    item = my_crystal.dequeue()
    print(f"Dequeued item: {item}")  # Output: "First"

    print(f"Queue size after dequeue: {my_crystal.size()}")  # Output: 2
    print(f"Is empty? {my_crystal.is_empty()}")  # Output: False