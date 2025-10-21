# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Source directory
SRCDIR = src

# Build directory
BUILDDIR = build

# Test directory
TESTDIR = test

# Source files (adjust these based on your project)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BUILDDIR)/%.o)

# Executable name
TARGET = main

# Test executable name
TEST_TARGET = test_runner

# Default target
all: build

# Build target
build: $(TARGET)

# Create build directory if it doesn't exist
$(BUILDDIR):
	mkdir -p $(BUILDDIR)

# Compile source files to object files
$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp | $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) $^ -o $@

# Test target
test: $(TEST_TARGET)
	./$(TEST_TARGET)

# Build test executable (assuming test files are in test directory)
$(TEST_TARGET): $(OBJECTS) $(wildcard $(TESTDIR)/*.cpp)
	$(CXX) $(CXXFLAGS) $(OBJECTS) $(wildcard $(TESTDIR)/*.cpp) -o $(TEST_TARGET)

# Clean target
clean:
	rm -rf $(BUILDDIR) $(TARGET) $(TEST_TARGET)

# Phony targets
.PHONY: all build test clean