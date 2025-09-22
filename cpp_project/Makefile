# Makefile for C++ project

# Compiler and flags
CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -g
INCLUDES = -I./include

# Directories
SRCDIR = src
INCDIR = include
BUILDDIR = build

# Source files (excluding test files)
SOURCES = $(filter-out $(SRCDIR)/test.cpp, $(wildcard $(SRCDIR)/*.cpp))
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BUILDDIR)/%.o)

# Target executable
TARGET = $(BUILDDIR)/main
TEST_TARGET = $(BUILDDIR)/test

# Default target
all: $(TARGET)

# Build the main executable
$(TARGET): $(OBJECTS) | $(BUILDDIR)
	$(CXX) $(OBJECTS) -o $@

# Compile source files to object files (excluding test files)
$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp | $(BUILDDIR)
	$(CXX) $(CXXFLAGS) $(INCLUDES) -c $< -o $@

# Test target
test: $(TEST_TARGET)
	./$(TEST_TARGET)

# Build the test executable
$(TEST_TARGET): $(BUILDDIR)/test.o $(filter-out $(BUILDDIR)/main.o, $(OBJECTS)) | $(BUILDDIR)
	$(CXX) $^ -o $@

# Compile test file
$(BUILDDIR)/test.o: $(SRCDIR)/test.cpp | $(BUILDDIR)
	$(CXX) $(CXXFLAGS) $(INCLUDES) -c $< -o $@

# Create build directory
$(BUILDDIR):
	mkdir -p $(BUILDDIR)

# Clean target
clean:
	rm -rf $(BUILDDIR)

# Phony targets
.PHONY: all clean test