# This is a simple Makefile to compile and clean a C project.
# It assumes the main source file is named 'main.c' and the executable will be named 'app'.

CC = gcc
CFLAGS = -Wall -g
SRCS = main.c
OBJS = $(SRCS:.c=.o)
TARGET = app

# The 'all' target is the default goal.
all: $(TARGET)

# Rule to link the executable from object files.
$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $(TARGET)

# Rule to compile source files into object files.
.c.o:
	$(CC) $(CFLAGS) -c $< -o $@

# The 'clean' target removes generated files.
clean:
	rm -f $(OBJS) $(TARGET)

# The 'help' target prints available targets.
help:
	@echo "Available targets:"
	@echo "  all   - Builds the $(TARGET) executable (default)."
	@echo "  clean - Removes object files and the executable."
	@echo "  help  - Shows this help message."

.PHONY: all clean help