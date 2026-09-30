.DEFAULT_GOAL := build

PYTHON ?= python3
JEMDOC ?= ../jemdoc
PORT ?= 8000

SOURCES := $(wildcard *.jemdoc)
PAGES := $(SOURCES:.jemdoc=.html)

.PHONY: build serve help
.DELETE_ON_ERROR:

build: $(PAGES)

%.html: %.jemdoc MENU mysite.conf $(JEMDOC) Makefile
	$(PYTHON) "$(JEMDOC)" -c mysite.conf -o "$@" "$<"

serve: build
	$(PYTHON) -m http.server $(PORT) --bind 127.0.0.1

help:
	@printf '%s\n' \
	  'make               Build the website HTML locally.' \
	  'make serve         Build and preview at http://127.0.0.1:8000 (Ctrl-C to stop).' \
	  'make serve PORT=8080  Use a different preview port.' \
	  'make help          Show these commands.'
