# Ruby class with inheritance and method overriding

# Parent class
class Animal
  def initialize(name)
    @name = name
  end

  def speak
    "#{@name} makes a sound"
  end

  def move
    "#{@name} is moving"
  end
end

# Child class that inherits from Animal
class Dog < Animal
  def initialize(name, breed)
    super(name)  # Call parent's initialize method
    @breed = breed
  end

  # Method overriding - this will override the parent's speak method
  def speak
    "#{@name} barks loudly!"
  end

  # Method that uses parent's method but adds functionality
  def full_info
    "#{speak} and is a #{@breed} breed"
  end
end

# Another child class to demonstrate different override
class Cat < Animal
  def speak
    # Overriding the parent method with different behavior
    "#{@name} meows softly"
  end
end

# Example usage
puts "=== Animal, Dog, and Cat Example ==="
generic_animal = Animal.new("Generic Animal")
puts generic_animal.speak

dog = Dog.new("Buddy", "Golden Retriever")
puts dog.speak  # This will use the overridden method
puts dog.full_info

cat = Cat.new("Whiskers")
puts cat.speak  # This will use the overridden method