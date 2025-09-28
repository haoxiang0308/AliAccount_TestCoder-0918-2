# Define the compiler
CXX = g++

# Define any compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Define the target executable name
TARGET = my_program

# Define the source directory and object directory
SRCDIR = src
OBJDIR = obj

# Find all source files in the source directory
SOURCES = $(wildcard $(SRCDIR)/*.cpp)

# Generate object file names from source file names
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)

# Default target
all: $(TARGET)

# Link the executable from object files
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $@

# Compile source files into object files
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (example)
test:
	@echo "Running tests..."
	# Add your test commands here, for example:
	# ./run_tests

# Clean target
clean:
	rm -rf $(OBJDIR) $(TARGET)

.PHONY: all clean test