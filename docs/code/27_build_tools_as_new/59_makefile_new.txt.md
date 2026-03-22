# 59_makefile_new.txt

Source: `27_build_tools_as_new/59_makefile_new.txt`

```text
# Makefile example (concept keywords: target, prerequisite, recipe, variable, rule)

# Variables
CC = gcc
CFLAGS = -Wall -Wextra -O2
TARGET = headers_demo
SRCS = 26_headers_as_new/58_use_headers_new.c 26_headers_as_new/58_math_utils_new.c
OBJS = $(SRCS:.c=.o)

# Default target
all: $(TARGET)

# Link step (target depends on object files)
$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(TARGET)

# Compile step (pattern rule)
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean build artifacts
clean:
	rm -f $(OBJS) $(TARGET)

# Notes:
# - target: the thing to build (e.g., headers_demo)
# - prerequisite: files needed before the target is built (e.g., .o files)
# - recipe: the commands that run (lines starting with a tab)
# - variable: reusable values like CC, CFLAGS
# - rule: target + prerequisites + recipe

# Try it:
# - Run: make
# - Run: make clean
# - Edit a .c file and run: make

```
