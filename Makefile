BUILD	:= build
SRCS 	:= $(wildcard src/*.s)
BINS 	:= $(patsubst src/%.s,${BUILD}/%,$(SRCS))

run:
	build/f256 ${path}

strace:
	strace build/f256 ${path}

all: $(BINS)
	ld -o ${BUILD}/f256 $(addsuffix .o,$^)

${BUILD}/%: src/%.s | build
	as -o $@.o $<

build:
	mkdir -p ${BUILD}

clean:
	rm -rf ${BUILD}

.PHONY: all clean run strace