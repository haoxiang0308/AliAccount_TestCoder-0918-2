# 简单的Makefile示例
# 包含编译和清理目标

# 编译器
CC = gcc

# 编译选项
CFLAGS = -Wall -g

# 目标文件
TARGET = hello

# 源文件
SRCS = hello.c

# 编译目标
$(TARGET): $(SRCS)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRCS)

# 清理目标
clean:
	rm -f $(TARGET)

# 重新编译
rebuild: clean $(TARGET)

# 帮助信息
help:
	@echo "可用的目标:"
	@echo "  all     - 编译程序 (默认目标)"
	@echo "  clean   - 清理生成的文件"
	@echo "  rebuild - 重新编译"
	@echo "  help    - 显示此帮助信息"

# 默认目标
all: $(TARGET)

.PHONY: clean rebuild help all