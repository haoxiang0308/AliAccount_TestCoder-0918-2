# This is a simple Makefile to compile and clean a C project.
# It assumes the source files are in the current directory and have a .c extension.
# It also assumes the output executable is named 'app'.

CC = gcc
CFLAGS = -Wall -g
SRCS = $(wildcard *.c)
OBJS = $(SRCS:.c=.o)
TARGET = app

# The 'all' target is the default target that builds the executable.
all: $(TARGET)

# The rule to link the executable from the object files.
$(TARGET): $(OBJS)
	$(CC) -o $@ $^

# The rule to compile a .c file into a .o file.
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# The 'clean' target removes the built executable and object files.
clean:
	rm -f $(TARGET) $(OBJS)

# The 'phony' target declares other targets that are not files.
.PHONY: all clean