# Contributing to Portunus

**Portunus, with Pratihar policies and Chitragupta audit.**

An open-source initiative by [Dinesh AI Academy](https://dineshaiacademy.com/). We welcome contributions to the platform's architecture, documentation, visual identity, and future implementation.

> **Foundation / pre-release.** The repository currently contains documentation and scaffolding. Package implementations, application directories, and runnable development environments are not yet present. Build, deployment, and CI files describe intended workflows; they are not a working installation guide.

## Contents

- [Code of conduct](#code-of-conduct)
- [Getting started](#getting-started)
- [Documentation and brand contributions](#documentation-and-brand-contributions)
- [Reporting issues and proposing features](#reporting-issues-and-proposing-features)
- [Pull request process](#pull-request-process)
- [Commit messages](#commit-messages)
- [Implementation and testing](#implementation-and-testing)
- [Community](#community)

## Code of conduct

This project follows our [Code of Conduct](CODE_OF_CONDUCT.md). By participating, you agree to uphold a welcoming and respectful environment for everyone.

## Getting started

1. Read the [platform overview](README.md), [documentation index](docs/README.md), and [architecture decision](docs/architecture/ADR-001-platform-overview.md).
2. Check [existing issues](https://github.com/dineshaiacademy/Portunus/issues) and the [roadmap](README.md#roadmap) before proposing work.
3. Discuss the issue and have it assigned to you, or create an issue for your contribution.
4. Fork the repository on GitHub and clone your fork. Documentation and SVG edits need Git, a text editor, and a browser; no application dependency installation is needed.

```bash
# Replace YOUR_USERNAME with your GitHub username.
git clone https://github.com/YOUR_USERNAME/Portunus.git
cd Portunus
git remote add upstream https://github.com/dineshaiacademy/Portunus.git
git remote -v
```

## Documentation and brand contributions

Start with the [brand guidelines](docs/brand/README.md). Keep Portunus as the platform, Pratihar as its policy engine, and Chitragupta as its audit log, with Dinesh AI Academy as the parent brand.

Useful contributions include clarifying architecture, improving onboarding, correcting links, documenting design decisions, and refining accessible SVG artwork. Keep future capabilities clearly labeled as planned.

Before submitting:

- Preview edited Markdown and check heading hierarchy, tables, and code fences.
- Check that relative links and image paths resolve from the file being edited.
- Preview SVG changes at their intended size and at a narrow width; verify legibility and useful accessible titles and descriptions.
- Use the approved product names, academy endorsement, and exact primary tagline: **Portunus. The port for every agent. The key to every tool.**
- Link new documentation from the [documentation index](docs/README.md) and update [CHANGELOG.md](CHANGELOG.md) under `Unreleased`.
- Include screenshots or rendered previews for visual changes and describe the checks performed in the pull request.

Documentation lives in this repository. A separate documentation website and documentation build server are not currently established here.

## Reporting issues and proposing features

### Bug reports

Search [existing issues](https://github.com/dineshaiacademy/Portunus/issues) first, then use the [bug report template](.github/ISSUE_TEMPLATE/bug_report.md). Include the affected file or environment, reproduction steps, expected behavior, and actual behavior. Redact secrets from logs and screenshots.

### Feature requests

Check the [roadmap](README.md#roadmap), then use the [feature request template](.github/ISSUE_TEMPLATE/feature_request.md). Explain the problem, who needs the feature, and the proposed behavior. Discuss large changes in an issue before implementation.

### Runtime adapters and architecture

New runtime adapters are part of the platform's planned implementation. Start with an issue describing the runtime lifecycle, transport, configuration, isolation, and failure handling. Use the [architecture documentation](docs/architecture/ADR-001-platform-overview.md) as the design reference; a runtime-adapter implementation guide has not yet been added.

## Pull request process

### Before submitting

- [ ] The issue is discussed and assigned to you, or you created it.
- [ ] Code follows the project style guides; implementation changes must pass lint checks.
- [ ] All tests pass, and new behavior is covered by tests.
- [ ] Documentation is updated and accurately distinguishes implemented and planned behavior.
- [ ] `CHANGELOG.md` is updated under `Unreleased`.
- [ ] The pull request describes validation results and any checks that could not run.

The current `Makefile` and workflows include targets for components that are not yet implemented. Do not describe those targets as working or report unrun checks as passing. Missing scaffolding does not waive the review and CI requirements below.

### Submitting

```bash
# Sync a clean local checkout with upstream.
git fetch upstream
git checkout main
git merge --ff-only upstream/main

# Create a focused branch.
git checkout -b docs/your-change

# Make your changes, then review and commit them.
git diff --check
git diff
git add -p
git commit -m "docs(brand): clarify the Portunus brand family"

# Push your branch and open a pull request on GitHub.
git push origin docs/your-change
```

Use the [pull request template](.github/PULL_REQUEST_TEMPLATE.md) and link the related issue.

### Review requirements

1. Automated CI checks run: lint, test, build, and security scan.
2. At least **one maintainer** must approve.
3. For architectural changes, **two maintainers** must approve.
4. Maintainers may request changes; please respond within 7 days.
5. Once approval is complete and **CI passes**, a maintainer will merge.

Report failing or unavailable checks in the pull request so they can be resolved with maintainers before merge.

## Commit messages

Use [Conventional Commits](https://www.conventionalcommits.org/):

```text
<type>(<scope>): <short description>

[optional body]

[optional footer(s)]
```

| Type | Purpose |
|------|---------|
| `feat` | New feature |
| `fix` | Bug fix |
| `docs` | Documentation |
| `style` | Formatting without behavior changes |
| `refactor` | Code restructuring |
| `perf` | Performance improvement |
| `test` | Tests |
| `chore` | Build, CI, or dependencies |
| `security` | Security fix |

Use a scope that identifies the affected area, such as `core`, `pratihar`, `chitragupta`, `docs`, `brand`, or `ci`. Future implementation scopes include `dashboard`, `cli`, `helm`, and `docker`.

```text
docs(brand): document component naming
docs(contributing): clarify the foundation-stage workflow
```

## Implementation and testing

Go is planned for the gateway and component services; Node.js and TypeScript are planned for application surfaces. Docker and Make are part of the deployment and automation scaffolding. Required versions and working install, development, and test commands should be documented alongside the first implementation.

The intended validation workflow includes linting, unit tests, integration tests, end-to-end tests, and coverage reporting. These are implementation requirements, not a claim that runnable suites already exist:

- Every new feature needs unit tests.
- Bug fixes must include a regression test.
- Integration tests should live in `tests/integration/` when introduced.
- Aim for at least 80% coverage on new code.
- Document dependencies, supported environments, and exact commands for any new test suite.

## Community

Use [GitHub Issues](https://github.com/dineshaiacademy/Portunus/issues) for project questions, bug reports, and feature proposals. Visit [Dinesh AI Academy](https://dineshaiacademy.com/) for the academy's programs and contact information.

Contributions are visible in the repository's commit and pull request history. Maintainers may highlight contributions in release notes as releases are prepared.

**Portunus. The port for every agent. The key to every tool.**
