# Простое правило для компиляции программы на C
CC = gcc
CFLAGS = -Wall -Wextra -std=c99
TARGET = program
SOURCES = main.c

$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCES)

clean:
	rm -f $(TARGET)

.PHONY: clean