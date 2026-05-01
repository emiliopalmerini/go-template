# Project Guide

## Project Overview

<!-- Describe the project purpose, primary entry point, and high-level architecture. -->

The codebase follows a **hexagonal slice architecture**: each business capability is a self-contained vertical slice with its own domain, ports, application service, and adapters.

## Tech Stack

- **Go 1.26.1**

<!-- Add libraries, datastores, frontend stack as the project grows. -->

## Project Structure

```
cmd/
  <binary>/                  # Entry points
internal/
  kernel/                    # Pure primitives (no I/O)
  platform/                  # Shared infrastructure
  <slice>/                   # Business capability slices
docs/adr/                    # Architecture decisions
```

Every slice follows the same internal layout:

```
internal/<slice>/
  doc.go                     # Package overview
  domain/                    # Pure types, value objects, invariants
  ports.go                   # Interfaces the slice depends on
  contract/                  # Types exposed to other slices
  app/                       # Application service (use cases)
  adapters/                  # Repository / HTTP / etc. implementations
```

## Common Commands

```bash
make check        # fmt + vet + lint + test
make test         # go test -v ./...
make test-cover   # Coverage report
make fmt vet      # Format and vet
make tidy         # go mod tidy
make clean        # Remove build artifacts
```

## Key Patterns

### Error Handling

Domain code returns typed errors. HTTP / CLI adapters map them to transport-specific responses.

### Slice Composition

Slices never import each other's internals. Cross-slice coordination goes through:

- **Contract types** (`internal/<slice>/contract`) for read-only data exposed to callers.
- **Bus events** (in-process pub/sub) for write-side reactions.
- Direct imports of `app` + `domain` value objects are allowed only from explicit composition packages.

### Structured Logging

Use `log/slog` with structured fields.

## Testing

```bash
go test ./...                           # All
go test ./internal/<slice>/...          # Single slice
go test -cover ./...                    # Coverage
```

## ADR Workflow

1. Pre-register the spec: write an ADR in `docs/adr/` defining inputs, outputs, edge cases, error conditions; get approval before coding.
2. Write tests in this order: acceptance -> unit -> integration. Tests encode the spec.
3. Verify all tests fail (compile error or assertion failure) before writing implementation.
4. Implement to make tests pass; commit when green.
5. Mark ADR status as Accepted once all tests are green.
6. Each ADR describes a small, atomic modification; one behavior at a time.
