.DEFAULT_GOAL := all

.PHONY: all generate clean tidy lint format

# Default target
all: generate tidy

# Generate code from proto files
generate:
	buf generate

# Clean generated files
clean:
	rm -rf gen/

# Update Go dependencies
tidy:
	cd go && go mod tidy

# Lint proto files
lint:
	buf lint

# Format proto files
format:
	buf format -w

# Show breaking changes
breaking:
	buf breaking --against 'https://gitlab.com/device-locator/api.git'

# Help command
help:
	@echo "Available commands:"
	@echo "  make generate  - Generate code from proto files"
	@echo "  make clean     - Remove generated files"
	@echo "  make tidy      - Update Go dependencies"
	@echo "  make lint      - Lint proto files"
	@echo "  make format    - Format proto files"
	@echo "  make breaking  - Check for breaking changes"
	@echo "  make all       - Generate code and update dependencies" 