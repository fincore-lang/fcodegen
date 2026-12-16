FINC ?= $(shell if [ -x /home/rossen/dev/fincore-lang/fincore/bin/finc ]; then echo /home/rossen/dev/fincore-lang/fincore/bin/finc; else echo finc; fi)

.PHONY: all build test clean

all: build test

build:
	mkdir -p bin
	$(FINC) build -o bin/fcodegen .

test:
	$(FINC) test -v ./opt
	$(FINC) test -v ./backend/x64
	$(FINC) test -v ./backend/aarch64
	$(FINC) test -v ./backend/riscv64
	$(FINC) test -v ./backend/wasm
	$(FINC) test -v ./backend/rp2040
	$(FINC) test -v ./backend/avr
	$(FINC) test -v ./backend/wgsl
	$(FINC) test -v ./memplan
	$(FINC) test -v ./tval
	$(FINC) test -v ./profile
	$(FINC) test -v ./baremetal
	$(FINC) test -v ./chain

clean:
	rm -rf bin
