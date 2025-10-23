# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: $(TARGET)

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

# Compile source files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (example - customize as needed)
test:
	@echo "Running tests..."
	# Add your test commands here, for example:
	# ./unit_tests
	# Or run your main program with test inputs:
	# ./$(TARGET) < test_input.txt

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Additional clean (removes all generated files)
distclean: clean
	rm -f *.o $(TARGET) core

.PHONY: all build test clean distclean