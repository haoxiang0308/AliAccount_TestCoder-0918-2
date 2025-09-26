# Define the compiler
CXX = g++

# Define any compiler flags (e.g., warnings, debug info)
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Define the name of the executable
TARGET = my_program

# Define source files (e.g., .cpp files)
SOURCES = main.cpp

# Define object files (derived from source files)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: $(TARGET)

# Link the executable from object files
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (example: run an executable or a script)
.PHONY: test
test:
	@echo "Running tests..."
	# Add your test commands here, e.g., ./run_tests or python -m pytest tests/
	# Example: ./$(TARGET)

# Clean target: remove generated files
.PHONY: clean
clean:
	rm -f $(OBJECTS) $(TARGET)

# Help target to show available commands
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  all    : Build the project (default)"
	@echo "  build  : Build the project"
	@echo "  test   : Run tests"
	@echo "  clean  : Remove generated files"
	@echo "  help   : Show this help message"

# Alias build to all
build: all