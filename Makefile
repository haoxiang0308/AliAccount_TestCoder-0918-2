# Variables
CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -g
SRCDIR = src
OBJDIR = obj
BINDIR = bin
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

$(TARGET): $(OBJECTS)
	@mkdir -p $(BINDIR)
	$(CXX) $(OBJECTS) -o $@
	@echo "Linking complete!"

$(OBJECTS): $(OBJDIR)/%.o : $(SRCDIR)/%.cpp
	@mkdir -p $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@
	@echo "Compiled "$<" successfully!"

# Test target (example)
.PHONY: test
test:
	@echo "Running tests..."
	# Add your test commands here, e.g., ./bin/test_runner
	@echo "Tests finished."

# Clean target
.PHONY: clean
clean:
	@echo "Cleaning build artifacts..."
	@rm -rf $(OBJDIR) $(BINDIR)
	@echo "Clean complete!"

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  all    - Same as 'build'"
	@echo "  build  - Compile the project"
	@echo "  test   - Run tests (stub)"
	@echo "  clean  - Remove build artifacts"
	@echo "  help   - Show this help message"