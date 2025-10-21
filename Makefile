# Makefile for Frappe Bench Commands

# Default target
.PHONY: all
all: migrate clear-cache clear-browser-cache restart

# Individual targets
.PHONY: migrate
migrate:
	@echo "Running bench migrate..."
	bench migrate

.PHONY: clear-cache
clear-cache:
	@echo "Clearing cache..."
	bench clear-cache

.PHONY: clear-browser-cache
clear-browser-cache:
	@echo "Clearing browser cache..."
	bench clear-website-cache

.PHONY: restart
restart:
	@echo "Restarting bench..."
	bench restart

# Combined command - runs all in sequence
.PHONY: update
update:
	@echo "Starting full update process..."
	@echo "Step 1/4: Running migrations..."
	bench migrate
	@echo "Step 2/4: Clearing cache..."
	bench clear-cache
	@echo "Step 3/4: Clearing browser cache..."
	bench clear-website-cache
	@echo "Step 4/4: Restarting services..."
	bench restart
	@echo "Update completed!"

# Help command
.PHONY: help
help:
	@echo "Available commands:"
	@echo "  make update     - Run all commands in sequence"
	@echo "  make migrate    - Run bench migrate"
	@echo "  make clear-cache - Clear server cache"
	@echo "  make clear-browser-cache - Clear browser cache"
	@echo "  make restart    - Restart bench services"
	@echo "  make all        - Same as 'make update'"
