# This is a simple Makefile to compile and clean a C project.
# It assumes a single source file named main.c and an output executable named my_program.

CC = gcc
CFLAGS = -Wall -g
TARGET = my_program
SOURCES = main.c

# The 'all' target is the default target that will be executed if you just type 'make'.
all: $(TARGET)

# Rule to build the target executable from its source files.
$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCES)

# The 'clean' target removes the compiled executable and any object files.
clean:
	rm -f $(TARGET) *.o

# The 'help' target prints out available commands.
help:
	@echo "Available targets:"
	@echo "  all    - Compiles the project (default)"
	@echo "  clean  - Removes the executable and object files"
	@echo "  help   - Shows this help message"

.PHONY: all clean help