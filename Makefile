CC = gcc
CFLAGS = -Wall -Wextra -g
BUILD_DIR = build

# Find all .c files in the current folder and strip the .c extension
SRCS := $(wildcard *.c)
TARGETS := $(SRCS:.c=)

# Default target: builds all .c files when running `make` with no arguments
all: $(TARGETS)

# Pattern rule: compiles each <Name>.c into build/<Name>
%: %.c
	mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) $< -o $(BUILD_DIR)/$@

clean:
	rm -rf $(BUILD_DIR)

.PHONY: all clean