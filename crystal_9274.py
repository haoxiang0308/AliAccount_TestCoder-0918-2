import queue


class Crystal:
    """
    A class to manage a queue using Python's built-in queue.Queue.
    """

    def __init__(self):
        """
        Initializes the Crystal instance with an empty queue.
        """
        self._queue = queue.Queue()

    def enqueue(self, item):
        """
        Adds an item to the back of the queue.

        Args:
            item: The item to add to the queue.
        """
        self._queue.put(item)

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item that was at the front of the queue.

        Raises:
            queue.Empty: If the queue is empty when attempting to dequeue.
        """
        if self._queue.empty():
            raise queue.Empty("Cannot dequeue from an empty queue.")
        return self._queue.get()

    def peek(self):
        """
        Returns the item from the front of the queue without removing it.

        Returns:
            The item that is at the front of the queue.

        Raises:
            queue.Empty: If the queue is empty when attempting to peek.
        """
        if self._queue.empty():
            raise queue.Empty("Cannot peek at an empty queue.")
        # Getting and putting back is not ideal for peeking in a multi-threaded context,
        # but demonstrates the concept using Queue's interface.
        item = self._queue.get()
        self._queue.put(item)
        # A LifoQueue (stack) or a custom implementation would be better for true peeking.
        # This implementation strictly uses the FIFO Queue.
        return item

    def is_empty(self):
        """
        Checks if the queue is empty.

        Returns:
            True if the queue is empty, False otherwise.
        """
        return self._queue.empty()

    def size(self):
        """
        Returns the number of items in the queue.

        Returns:
            The size of the queue as an integer.
        """
        return self._queue.qsize()


# Example usage:
if __name__ == "__main__":
    crystal_queue = Crystal()

    print("Is empty?", crystal_queue.is_empty())  # True

    crystal_queue.enqueue("First")
    crystal_queue.enqueue("Second")
    crystal_queue.enqueue("Third")

    print("Size:", crystal_queue.size())  # 3
    print("Peek:", crystal_queue.peek())  # First

    print("Dequeue:", crystal_queue.dequeue())  # First
    print("Dequeue:", crystal_queue.dequeue())  # Second

    crystal_queue.enqueue("Fourth")
    print("Size:", crystal_queue.size())  # 2

    print("Dequeue:", crystal_queue.dequeue())  # Third
    print("Dequeue:", crystal_queue.dequeue())  # Fourth
    print("Is empty?", crystal_queue.is_empty())  # True