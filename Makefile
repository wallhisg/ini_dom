# Compiler and flags
CC := gcc
CFLAGS := -std=c99 -Wall -Wextra
LDFLAGS :=

# Sources and targets
SRCS := ini_dom.c UT_INI_DOM.c
OBJS := $(SRCS:.c=.o)
TARGET := UT_INI_DOM

.PHONY: all clean run debug

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $@ $(LDFLAGS)

# Pattern rule for compiling .c to .o
%.o: %.c ini_dom.h
	$(CC) $(CFLAGS) -c $< -o $@

run: $(TARGET)
	./$(TARGET)

debug: CFLAGS += -O0 -g
debug: clean all

clean:
	rm -f $(OBJS) $(TARGET)


