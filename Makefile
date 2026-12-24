BLOOD ?= blood

build:
	@$(BLOOD) build -o sborders

check:
	@$(BLOOD) check

lint:
	@$(BLOOD) lint

test:
	@$(BLOOD) test

.DEFAULT_GOAL := build
.PHONY: build check lint test
