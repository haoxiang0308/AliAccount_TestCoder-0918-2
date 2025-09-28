# Makefile for a generic C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Source files (add your .cpp files here)
SOURCES = main.cpp

# Object files (corresponding .o files for sources)
OBJECTS = $(SOURCES:.cpp=.o)

# Executable name
TARGET = my_program

# Default target
.PHONY: all
all: $(TARGET)

# Link the executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (example, customize as needed)
.PHONY: test
test:
	@echo "Running tests..."
	./$(TARGET) --run-tests
	@echo "Tests finished."

# Clean target
.PHONY: clean
clean:
	rm -f $(OBJECTS) $(TARGET)

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  all    - Build the project (default)"
	@echo "  build  - Build the project"
	@echo "  test   - Run tests"
	@echo "  clean  - Remove build artifacts"
	@echo "  help   - Show this help message"

# Alias build to all
.PHONY: build
build: all