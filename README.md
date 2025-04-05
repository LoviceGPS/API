# Device Locator (lovice) APIs

This repository contains the Protocol Buffer definitions for the Device Locator service.

## Structure

- `types/` - Common type definitions
- `positions/` - Position-related service definitions
- `gen/` - Generated code (do not edit)
  - `go/` - Generated Go code
  - `es/` - Generated TypeScript code

## Development

### Prerequisites

- [buf CLI](https://buf.build/docs/installation) installed
- Go 1.24 or later
- Node.js 18 or later (for TypeScript generation)

### Available Commands

The repository includes a Makefile with common development commands. Simply running `make` will execute the default target (`make all`):

```bash
# Default command - generates code and updates dependencies
make

# Generate code and update dependencies (same as just 'make')
make all

# Generate code from proto files
make generate

# Remove generated files
make clean

# Download Go dependencies
make tidy

# Lint proto files
make lint

# Format proto files
make format

# Show available commands
make help
```

### Development Workflow

1. Clone the repository:
   ```bash
   git clone gitlab.com/device-locator/apis.git
   cd apis
   ```

2. Download depedencies and generate code:
   ```bash
   make
   ```

3. Make your changes to the proto files

4. Format and lint your changes:
   ```bash
   make format
   make lint
   ```

5. Generate updated code:
   ```bash
   make generate
   # Or just use `make`
   make
   ```

6. Commit both the proto files and generated code

## Usage

### For Go Services

1. Add this repository as a dependency in your `go.mod`:
   ```
   require gitlab.com/device-locator/apis v0.0.0
   replace gitlab.com/device-locator/apis => ../apis
   ```

2. Import the generated code:
   ```go
   import "gitlab.com/device-locator/apis/gen/go/device_locator/types"
   ```

### For TypeScript/JavaScript Clients

1. Add this repository as a dependency in your `package.json`:
   ```json
   {
     "dependencies": {
       "@device-locator/apis": "gitlab:device-locator/apis"
     }
   }
   ```

2. Import the generated code:
   ```typescript
   import { types } from '@device-locator/apis/gen/es/types';
   ``` 