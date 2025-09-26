# This is a simple Makefile to compile and clean a C project.
# It assumes a single source file named main.c and an output executable named program.

CC = gcc
CFLAGS = -Wall -g # Enable all warnings and debug symbols
TARGET = program
SOURCES = main.c
OBJECTS = $(SOURCES:.c=.o)

# The 'all' target is the default goal.
all: $(TARGET)

# Rule to link the executable from object files.
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Rule to compile source files into object files.
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# The 'clean' target removes generated files.
clean:
	rm -f $(OBJECTS) $(TARGET)

# The 'run' target compiles (if necessary) and runs the program.
run: all
	./$(TARGET)

.PHONY: all clean run