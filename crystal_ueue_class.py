import queue
import threading
import time

class Crystal:
    """
    A class to manage a queue with thread-safe operations.
    """

    def __init__(self):
        """
        Initializes the Crystal instance with an internal queue and a lock.
        """
        self._queue = queue.Queue()
        self._lock = threading.Lock()

    def enqueue(self, item):
        """
        Adds an item to the end of the queue.

        Args:
            item: The item to be added to the queue.
        """
        with self._lock:
            self._queue.put(item)
            print(f"Enqueued: {item}")

    def dequeue(self):
        """
        Removes and returns the item from the front of the queue.

        Returns:
            The item removed from the front of the queue, or None if the queue was empty.
        """
        with self._lock:
            if not self._queue.empty():
                item = self._queue.get()
                print(f"Dequeued: {item}")
                return item
            else:
                print("Dequeue operation requested, but queue is empty.")
                return None

    def peek(self):
        """
        Returns the item from the front of the queue without removing it.

        Returns:
            The item at the front of the queue, or None if the queue is empty.
        """
        with self._lock:
            if not self._queue.empty():
                # Getting an item might remove it, so we use a different approach.
                # The queue module doesn't have a direct peek. We can simulate it by
                # getting the item, putting it back, and returning it, but that's not atomic
                # with other operations. A better design might use a different underlying structure
                # or accept the potential race condition for a peek operation.
                # Here, we'll use a potentially non-atomic method for demonstration.
                # A true peek is difficult with a standard Queue without locking other operations.
                # Let's assume the user will handle synchronization externally if needed for peek.
                # Or, we can just return the result of a non-blocking get if it succeeds.
                try:
                    item = self._queue.queue[0]  # Access the internal list, first item
                    print(f"Peeked (non-atomic): {item}")
                    return item
                except IndexError:
                    print("Peek operation requested, but queue is empty.")
                    return None
            else:
                print("Peek operation requested, but queue is empty.")
                return None

    def is_empty(self):
        """
        Checks if the queue is empty.

        Returns:
            True if the queue is empty, False otherwise.
        """
        with self._lock:
            is_empty = self._queue.empty()
            print(f"Queue is empty: {is_empty}")
            return is_empty

    def size(self):
        """
        Returns the number of items in the queue.

        Returns:
            The current size of the queue.
        """
        with self._lock:
            size = self._queue.qsize() # Note: qsize() is not reliable on all platforms
            print(f"Current queue size: {size}")
            return size


# Example usage:
if __name__ == "__main__":
    crystal_queue = Crystal()

    crystal_queue.enqueue("Item 1")
    crystal_queue.enqueue("Item 2")
    crystal_queue.enqueue("Item 3")

    crystal_queue.peek()
    crystal_queue.size()

    crystal_queue.dequeue()
    crystal_queue.dequeue()

    crystal_queue.size()
    crystal_queue.is_empty()

    crystal_queue.dequeue()
    crystal_queue.dequeue() # Attempt to dequeue from an empty queue