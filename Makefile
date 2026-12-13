CC 		?= gcc
CFLAGS  ?= -Wall -Wextra -O2 -Wpedantic -Iinclude
TFLAGS  := -Wall -Wextra -O0 -Wpedantic -Iinclude -Itests -g

SRCS_C  := $(wildcard src/*.c)
SRCS_S  := $(wildcard src/*.s)
SRCS_T  := $(wildcard tests/*.c)
TESTS   := $(wildcard tests/*.c)
OBJS    := $(patsubst src/%.c,build/%.o,$(SRCS_C)) \
          $(patsubst src/%.s,build/%.o,$(SRCS_S))
TOBJS   := $(patsubst tests/%.c,build/%.o,$(SRCS_T))

LIB := build/libfastr.a

.PHONY: lib clean test

test: $(TOBJS) | lib
	$(CC) $(TFLAGS) $^ -Lbuild -lfastr -lcunit -o build/test
	build/test

lib: $(LIB)

$(LIB): $(OBJS)
	ar rcs $@ $^

# Исходные файлы C
build/%.o: src/%.c | build
	$(CC) $(CFLAGS) -c -o $@ $<

# Исходные файлы ASM
build/%.o: src/%.s | build
	as -o $@ $<

# Исходные файлы тестов
build/%.o: tests/%.c | build
	$(CC) $(TFLAGS) -c -o $@ $<

build:
	mkdir -p build

clean:
	rm -rf build
