# ============================================================
# Portunus Makefile
# Run `make help` to see all available targets.
# ============================================================

.DEFAULT_GOAL := help
.PHONY: help install dev dev-core dev-dashboard build build-core build-cli \
        test test-unit test-integration test-e2e test-coverage lint \
        docs-dev docs-build clean docker-up docker-down

# ─── Variables ───────────────────────────────────────────────
GO_VERSION    := 1.22
NODE_VERSION  := 20
BINARY_DIR    := ./bin
CORE_MAIN     := ./packages/portunus-core/cmd/portunus
CLI_MAIN      := ./apps/cli/cmd/portunus-cli
VERSION       ?= $(shell git describe --tags --always --dirty 2>/dev/null || echo "dev")
LDFLAGS       := -ldflags "-X main.version=$(VERSION) -X main.buildDate=$(shell date -u +%Y-%m-%dT%H:%M:%SZ)"

# ─── Colours ─────────────────────────────────────────────────
BOLD  := \033[1m
RESET := \033[0m
GREEN := \033[32m
CYAN  := \033[36m

# ─────────────────────────────────────────────────────────────

##@ Help

help: ## Show this help message
	@echo ""
	@echo "  $(BOLD)Portunus$(RESET) — The Universal MCP Gateway & AI Tool Platform"
	@echo ""
	@awk 'BEGIN {FS = ":.*##"; printf "Usage: make $(CYAN)<target>$(RESET)\n\n"} \
	  /^[a-zA-Z_-]+:.*?##/ { printf "  $(CYAN)%-22s$(RESET) %s\n", $$1, $$2 } \
	  /^##@/ { printf "\n$(BOLD)%s$(RESET)\n", substr($$0, 5) }' $(MAKEFILE_LIST)
	@echo ""

##@ Setup

install: ## Install all dependencies
	@echo "$(GREEN)Installing Go dependencies...$(RESET)"
	go mod download
	cd packages/portunus-core && go mod download
	cd packages/pratihar && go mod download
	cd packages/chitragupta && go mod download
	@echo "$(GREEN)Installing Node dependencies...$(RESET)"
	npm ci --workspaces --if-present
	@echo "$(GREEN)✓ All dependencies installed$(RESET)"

##@ Development

dev: ## Start full local development stack (Docker Compose)
	docker compose up -d
	@echo "$(GREEN)✓ Portunus running at http://localhost:8080$(RESET)"
	@echo "$(GREEN)✓ Dashboard at http://localhost:3000$(RESET)"

dev-core: ## Start core gateway in development mode (hot-reload)
	cd packages/portunus-core && go run $(CORE_MAIN) --config ../../portunus.yaml --dev

dev-dashboard: ## Start dashboard in development mode
	cd apps/dashboard && npm run dev

logs: ## Tail Docker Compose logs
	docker compose logs -f

##@ Build

build: build-core build-cli ## Build all binaries

build-core: ## Build the core gateway binary
	@mkdir -p $(BINARY_DIR)
	cd packages/portunus-core && go build $(LDFLAGS) -o ../../$(BINARY_DIR)/portunus $(CORE_MAIN)
	@echo "$(GREEN)✓ Core binary: $(BINARY_DIR)/portunus$(RESET)"

build-cli: ## Build the CLI binary
	@mkdir -p $(BINARY_DIR)
	cd apps/cli && go build $(LDFLAGS) -o ../../$(BINARY_DIR)/portunus-cli $(CLI_MAIN)
	@echo "$(GREEN)✓ CLI binary: $(BINARY_DIR)/portunus-cli$(RESET)"

build-dashboard: ## Build the dashboard for production
	cd apps/dashboard && npm run build
	@echo "$(GREEN)✓ Dashboard built$(RESET)"

##@ Testing

test: test-unit ## Run all tests (unit by default)

test-unit: ## Run unit tests
	@echo "$(GREEN)Running unit tests...$(RESET)"
	go test ./packages/... -v -race -count=1

test-integration: ## Run integration tests (requires Docker)
	@echo "$(GREEN)Running integration tests...$(RESET)"
	go test ./tests/integration/... -v -tags integration

test-e2e: ## Run end-to-end tests
	@echo "$(GREEN)Running E2E tests...$(RESET)"
	go test ./tests/e2e/... -v -tags e2e

test-coverage: ## Run tests with coverage report
	@echo "$(GREEN)Running tests with coverage...$(RESET)"
	go test ./... -coverprofile=coverage.out -covermode=atomic
	go tool cover -html=coverage.out -o coverage.html
	@echo "$(GREEN)✓ Coverage report: coverage.html$(RESET)"

##@ Quality

lint: ## Run all linters
	@echo "$(GREEN)Linting Go code...$(RESET)"
	golangci-lint run ./...
	@echo "$(GREEN)Linting Node code...$(RESET)"
	npm run lint --workspaces --if-present
	@echo "$(GREEN)✓ Lint passed$(RESET)"

fmt: ## Format all code
	gofmt -w ./packages ./apps/cli
	npm run format --workspaces --if-present

##@ Documentation

docs-dev: ## Start documentation dev server
	cd docs && npm run dev

docs-build: ## Build documentation
	cd docs && npm run build

##@ Docker

docker-up: ## Start Docker Compose stack
	docker compose up -d

docker-down: ## Stop Docker Compose stack
	docker compose down

docker-build: ## Build all Docker images
	docker compose build

##@ Utilities

clean: ## Remove build artifacts
	rm -rf $(BINARY_DIR) dist/ coverage.out coverage.html
	find . -name "*.test" -delete
	@echo "$(GREEN)✓ Cleaned$(RESET)"

version: ## Print version
	@echo $(VERSION)
