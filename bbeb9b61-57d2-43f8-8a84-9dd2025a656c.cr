# Crystal class for managing a queue
class Crystal
  def initialize
    @queue = Array(String).new
  end

  # Add an item to the end of the queue
  def enqueue(item : String)
    @queue << item
  end

  # Remove and return the first item from the queue
  def dequeue : String?
    @queue.shift
  end

  # Return the first item without removing it
  def peek : String?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Return the size of the queue
  def size : Int32
    @queue.size
  end

  # Display all items in the queue
  def display
    puts @queue.join(" -> ")
  end
end

# Example usage
crystal = Crystal.new
crystal.enqueue("First")
crystal.enqueue("Second")
crystal.enqueue("Third")
puts "Queue size: #{crystal.size}"
crystal.display
puts "Dequeued: #{crystal.dequeue}"
puts "New size: #{crystal.size}"
crystal.display