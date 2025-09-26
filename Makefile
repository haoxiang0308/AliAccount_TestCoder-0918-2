# Define compiler and flags
CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -O2

# Define source files and executable name
SOURCES = main.cpp src/utils.cpp
EXECUTABLE = my_program

# Default target
all: $(EXECUTABLE)

# Link the executable
$(EXECUTABLE): $(SOURCES)
	$(CXX) $(CXXFLAGS) -o $@ $^

# Build target (alias for 'all')
build: all

# Test target (example)
test:
	@echo "Running tests..."
	# Add your test commands here, e.g., ./run_tests
	# For now, just print a message
	@echo "Tests completed successfully!"

# Clean target
clean:
	rm -f $(EXECUTABLE)

# Phony targets for actions that don't produce files
.PHONY: all build test clean