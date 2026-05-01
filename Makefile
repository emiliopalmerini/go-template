# ==============================================================================
# Go Template
# ==============================================================================

# Build info
VERSION ?= $(shell git describe --tags --always --dirty 2>/dev/null || echo "dev")
COMMIT  ?= $(shell git rev-parse --short HEAD 2>/dev/null || echo "unknown")
DATE    ?= $(shell date -u +"%Y-%m-%dT%H:%M:%SZ")

# Go settings
GO      := go
GOFLAGS := -v

# Detect OS and architecture
UNAME_S := $(shell uname -s)
UNAME_M := $(shell uname -m)

# ==============================================================================
# MAIN TARGETS
# ==============================================================================

.PHONY: all
all: check ## Run all checks (default)

.PHONY: help
help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

# ==============================================================================
# QUALITY
# ==============================================================================

.PHONY: fmt
fmt: ## Format Go code
	@echo "Formatting code..."
	@$(GO) fmt ./...

.PHONY: vet
vet: ## Run go vet
	@echo "Running go vet..."
	@$(GO) vet ./...

.PHONY: lint
lint: ## Run golangci-lint
	@echo "Running linter..."
	@golangci-lint run ./...

.PHONY: tidy
tidy: ## Tidy go.mod
	@$(GO) mod tidy

.PHONY: check
check: fmt vet lint test ## Run all checks (fmt, vet, lint, test)

# ==============================================================================
# TESTING
# ==============================================================================

.PHONY: test
test: fmt vet ## Run tests
	@echo "Running tests..."
	@$(GO) test $(GOFLAGS) ./...

.PHONY: test-short
test-short: ## Run tests (short mode)
	@$(GO) test -short $(GOFLAGS) ./...

.PHONY: test-cover
test-cover: fmt vet ## Run tests with coverage
	@echo "Running tests with coverage..."
	@$(GO) test -coverprofile=coverage.out -covermode=atomic ./...
	@$(GO) tool cover -html=coverage.out -o coverage.html
	@echo "Coverage report: coverage.html"

.PHONY: test-cover-func
test-cover-func: ## Show coverage by function
	@$(GO) test -coverprofile=coverage.out ./...
	@$(GO) tool cover -func=coverage.out

.PHONY: bench
bench: ## Run benchmarks
	@$(GO) test -bench=. -benchmem ./...

# ==============================================================================
# CLEANUP
# ==============================================================================

.PHONY: clean
clean: ## Clean build artifacts
	@echo "Cleaning..."
	@rm -rf bin tmp
	@rm -f coverage.out coverage.html
	@echo "Clean!"

# ==============================================================================
# INFO
# ==============================================================================

.PHONY: version
version: ## Show version info
	@echo "Version: $(VERSION)"
	@echo "Commit:  $(COMMIT)"
	@echo "Date:    $(DATE)"

.PHONY: info
info: ## Show project info
	@echo "Go version: $(shell $(GO) version)"
	@echo "Platform:   $(UNAME_S)/$(UNAME_M)"
