ECOSYSTEM ?= ../ecosystem

.PHONY: all test clean

all: test

test:
	python3 $(ECOSYSTEM)/selfhost/check.py

clean:
	rm -rf bin
