# 简单的Makefile示例，包含编译和清理目标

CC = gcc
CFLAGS = -Wall -g
SRCDIR = src
OBJDIR = obj
SOURCES = $(wildcard $(SRCDIR)/*.c)
OBJECTS = $(SOURCES:$(SRCDIR)/%.c=$(OBJDIR)/%.o)
TARGET = myprogram

# 默认目标
all: $(TARGET)

# 编译目标
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# 创建对象文件目录
$(OBJDIR):
	mkdir -p $(OBJDIR)

# 编译源文件到对象文件
$(OBJDIR)/%.o: $(SRCDIR)/%.c | $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@

# 清理目标
clean:
	rm -f $(OBJECTS) $(TARGET)
	rmdir $(OBJDIR) 2>/dev/null || true

# 深度清理
distclean: clean
	rm -f $(TARGET)

# 显示帮助信息
help:
	@echo "可用的目标:"
	@echo "  all      - 编译程序 (默认)"
	@echo "  clean    - 清理对象文件和可执行文件"
	@echo "  distclean - 清理所有构建产物"
	@echo "  help     - 显示此帮助信息"

.PHONY: all clean distclean help