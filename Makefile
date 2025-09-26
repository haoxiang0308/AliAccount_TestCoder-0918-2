# 定义变量
CC = gcc
CFLAGS = -Wall -g
TARGET = myprogram
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# 默认目标
all: $(TARGET)

# 链接目标
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# 编译源文件
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# 清理目标
clean:
	rm -f $(OBJECTS) $(TARGET)

# 帮助信息
help:
	@echo "Available targets:"
	@echo "  all    - Build the program (default)"
	@echo "  clean  - Remove object files and the executable"
	@echo "  help   - Show this help message"

.PHONY: all clean help