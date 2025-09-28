# This is a sample Makefile with 'build' and 'clean' targets.
# The 'build' target compiles a hypothetical C program.
# The 'clean' target removes the compiled executable.

CC=gcc
CFLAGS=-Wall -g
TARGET=my_program
SOURCES=main.c utils.c

# Default target
all: $(TARGET)

# Link the executable
$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCES)

# Clean up build artifacts
clean:
	rm -f $(TARGET)

.PHONY: all clean