.DEFAULT_GOAL := all

.PHONY: all generate tidy lint format build-es publish

# Default target
all: generate tidy lint format build-es

# Generate code from proto files
generate:
	buf generate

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

build-es:
	cd es && bun run build

# Publish a new version
publish:
	./publish.sh

# Help command
help:
	@echo "Available commands:"
	@echo "  make           - Alias for make all"
	@echo "  make all       - Generate code, update dependencies, lint, and format" 
	@echo "  make help      - Show this help message"
	@echo "  make generate  - Generate code from proto files"
	@echo "  make tidy      - Update Go dependencies"
	@echo "  make lint      - Lint proto files"
	@echo "  make format    - Format proto files"
	@echo "  make breaking  - Check for breaking changes against remote git repo"
	@echo "  make publish   - Run the publishing workflow (build, tag, push, npm publish)"