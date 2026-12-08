.PHONY: all build test run install clean

PREFIX ?= $(HOME)/.local
HLC ?= hlc

all: build

build:
	mkdir -p build
	$(HLC) build -O3 -o build/hl-zbench

test:
	$(HLC) test -I src tests/

run: build
	./build/hl-zbench --vs

install: build
	mkdir -p $(PREFIX)/bin
	cp build/hl-zbench $(PREFIX)/bin/hl-zbench
	chmod +x $(PREFIX)/bin/hl-zbench

clean:
	rm -rf build
