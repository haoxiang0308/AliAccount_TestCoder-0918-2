# Crystal class for managing a queue
class CrystalQueue(T)
  def initialize
    @items = Array(T).new
  end

  # Add an item to the end of the queue
  def push(item : T)
    @items << item
  end

  # Remove and return the first item from the queue
  def pop : T?
    return nil if @items.empty?
    @items.shift
  end

  # Return the first item without removing it
  def peek : T?
    return nil if @items.empty?
    @items.first
  end

  # Check if the queue is empty
  def empty? : Bool
    @items.empty?
  end

  # Get the size of the queue
  def size : Int32
    @items.size
  end

  # Clear the queue
  def clear
    @items.clear
  end

  # String representation of the queue
  def to_s : String
    "CrystalQueue#{@items}"
  end

  # Alias for push method
  alias enqueue = push

  # Alias for pop method
  alias dequeue = pop
end

# Example usage
queue = CrystalQueue(Int32).new
queue.push(1)
queue.push(2)
queue.push(3)

puts "Queue size: #{queue.size}"
puts "Peek first: #{queue.peek}"
puts "Dequeue item: #{queue.pop}"
puts "Queue after dequeue: #{queue.to_s}"
puts "Queue is empty: #{queue.empty?}"