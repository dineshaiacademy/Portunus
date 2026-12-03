# Contributing to Portunus

Thank you for your interest in contributing to **Portunus** — the universal MCP gateway and AI tool platform. We welcome contributions from developers, designers, writers, and anyone passionate about building the open infrastructure for the AI-native era.

---

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Setup](#development-setup)
- [How to Contribute](#how-to-contribute)
- [Pull Request Process](#pull-request-process)
- [Commit Message Format](#commit-message-format)
- [Testing](#testing)
- [Documentation](#documentation)
- [Community](#community)

---

## Code of Conduct

This project follows our [Code of Conduct](CODE_OF_CONDUCT.md). By participating, you agree to uphold a welcoming and respectful environment for everyone.

---

## Getting Started

1. **Star the repository** to show your support ⭐
2. **Browse open issues** — look for `good first issue` or `help wanted` labels
3. **Join our Discord** at [discord.gg/portunus](https://discord.gg/portunus) to introduce yourself
4. **Read the architecture docs** in `docs/architecture/` to understand the system

---

## Development Setup

### Prerequisites

| Tool | Version | Purpose |
|------|---------|---------|
| Node.js | 20+ | Dashboard, CLI |
| Go | 1.22+ | Core gateway |
| Docker | 24+ | Local deployment |
| Make | 3.8+ | Build automation |
| Git | 2.40+ | Version control |

### Fork and Clone

```bash
# 1. Fork the repository on GitHub (click the Fork button)

# 2. Clone your fork
git clone https://github.com/YOUR_USERNAME/portunus.git
cd portunus

# 3. Add the upstream remote
git remote add upstream https://github.com/dineshaiacademy/portunus.git

# 4. Verify remotes
git remote -v
```

### Install Dependencies

```bash
# Install all dependencies across the monorepo
make install

# Or individually:
cd packages/portunus-core && go mod download
cd packages/pratihar && go mod download
cd apps/dashboard && npm install
cd apps/cli && npm install
```

### Start Local Development

```bash
# Start all services (gateway, dashboard, database)
make dev

# Start individual services
make dev-core         # Core gateway only
make dev-dashboard    # Dashboard only

# View logs
make logs
```

The dashboard will be available at `http://localhost:3000`.
The API gateway at `http://localhost:8080`.

---

## How to Contribute

### 🐛 Reporting Bugs

1. Search [existing issues](https://github.com/dineshaiacademy/portunus/issues) first
2. Use the [bug report template](.github/ISSUE_TEMPLATE/bug_report.md)
3. Include: environment details, reproduction steps, expected vs actual behaviour
4. Attach logs if relevant (redact sensitive data)

### 💡 Feature Requests

1. Check the [roadmap](README.md#️-roadmap) first
2. Use the [feature request template](.github/ISSUE_TEMPLATE/feature_request.md)
3. Explain the use case clearly — *why* is this needed?
4. Consider discussing in Discord before opening a large feature request

### 📖 Documentation

Documentation improvements are always welcome:
- Fix typos, grammar, or outdated information
- Add examples and tutorials
- Translate docs to other languages (create `docs/i18n/` folders)

### 🔌 Adding MCP Runtime Adapters

Adding support for a new programming language runtime is high-impact. See [docs/guides/adding-runtimes.md](docs/guides/adding-runtimes.md).

---

## Pull Request Process

### Before Submitting

- [ ] The issue is discussed and assigned to you (or you created it)
- [ ] Code follows the style guides (`make lint`)
- [ ] All tests pass (`make test`)
- [ ] New behaviour is covered by tests
- [ ] Documentation is updated
- [ ] `CHANGELOG.md` is updated under `Unreleased`

### Submitting

```bash
# 1. Sync with upstream
git fetch upstream
git checkout main
git merge upstream/main

# 2. Create a feature branch
git checkout -b feat/your-feature-name

# 3. Make your changes, commit (see format below)
git add -p     # stage changes interactively
git commit -m "feat(core): add WebSocket transport support"

# 4. Push and open a PR
git push origin feat/your-feature-name
```

Then open a Pull Request on GitHub. Use the PR template and link the related issue.

### PR Review Process

1. Automated CI checks run (lint, test, build, security scan)
2. At least **one maintainer** must approve
3. For architectural changes: **two maintainers** must approve
4. Maintainers may request changes — please respond within 7 days
5. Once approved and CI passes, a maintainer will merge

---

## Commit Message Format

We follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <short description>

[optional body]

[optional footer(s)]
```

### Types

| Type | When to use |
|------|-------------|
| `feat` | New feature |
| `fix` | Bug fix |
| `docs` | Documentation only |
| `style` | Formatting, no logic change |
| `refactor` | Code restructure, no feature/fix |
| `perf` | Performance improvement |
| `test` | Adding or fixing tests |
| `chore` | Build, CI, dependencies |
| `security` | Security fix |

### Scopes

`core`, `pratihar`, `chitragupta`, `dashboard`, `cli`, `helm`, `docker`, `docs`, `ci`

### Examples

```
feat(pratihar): add OPA policy bundle support
fix(core): resolve memory leak in WebSocket handler
docs(contributing): add Windows setup instructions
security(chitragupta): enforce HMAC signature on audit writes
```

---

## Testing

### Running Tests

```bash
# All tests
make test

# Unit tests only
make test-unit

# Integration tests (requires Docker)
make test-integration

# End-to-end tests
make test-e2e

# With coverage
make test-coverage
```

### Writing Tests

- Every new feature needs unit tests
- Bug fixes must include a regression test
- Integration tests live in `tests/integration/`
- Aim for ≥80% code coverage on new code

---

## Documentation

Docs live in the `docs/` directory and are published to [docs.portunus.dev](https://docs.portunus.dev).

```bash
# Start the docs development server
make docs-dev

# Build docs
make docs-build
```

---

## Community

| Channel | Purpose |
|---------|---------|
| [GitHub Discussions](https://github.com/dineshaiacademy/portunus/discussions) | General questions, ideas |
| [Discord](https://discord.gg/portunus) | Real-time chat |
| [GitHub Issues](https://github.com/dineshaiacademy/portunus/issues) | Bug reports, features |
| [Twitter/X](https://x.com/dineshaiacademy) | Announcements |

---

## Recognition

All contributors are recognized in our [CONTRIBUTORS.md](CONTRIBUTORS.md) and in release notes. Significant contributors may be invited to join the **Portunus Maintainers** team.

---

*Thank you for helping build the open infrastructure of the AI-native era. 🚀*
