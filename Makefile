# Makefile for checking all C files

# Find all C files in subdirectories
SRCS := $(shell find . -name "*.c")
# Convert source files to object file names (we don't actually keep them)
OBJS := $(SRCS:.c=.o)

# Default target
all: check

# Compile every file but don't link, to check for syntax errors
check: $(OBJS)
	@echo "All files compiled successfully!"

# Rule to compile each source file
%.o: %.c
	@echo "Checking $<..."
	@gcc -fsyntax-only "$<"

# Clean target (optional, since we don't produce binaries with -fsyntax-only)
clean:
	@echo "Clean complete."

.PHONY: all check clean
