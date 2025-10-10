# Define the compiler
CXX = g++

# Define any compiler flags (e.g., warnings, C++ standard)
CXXFLAGS = -Wall -Wextra -std=c++17

# Define the name of the executable
TARGET = my_program

# Define the source files
SOURCES = main.cpp

# Define the object files
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: $(TARGET)

# Rule to build the executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Rule to build object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (example: assumes a test executable can be built)
test: $(TARGET)
	@echo "Running tests..."
	./$(TARGET)

# Clean target to remove generated files
clean:
	rm -f $(OBJECTS) $(TARGET)

# Phony targets for convenience
.PHONY: all test clean