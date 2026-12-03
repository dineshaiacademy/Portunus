# Changelog

All notable changes to Portunus will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [Unreleased]

### Changed
- Established the Portunus platform, Pratihar policy engine, and Chitragupta audit log as an endorsed product family under Dinesh AI Academy
- Applied the approved tagline: “Portunus. The port for every agent. The key to every tool.”
- Introduced academy-aligned navy and amber artwork, light/dark logo and hero variants, coordinated component icons, and a 1200 × 630 social preview
- Added brand guidelines and reusable design tokens sourced from dineshaiacademy.com
- Refined the README, documentation index, contributor guide, and component descriptions to distinguish current scaffolding from planned capabilities
- Preserved the roadmap and deployment direction in dedicated documentation

### Added
- Initial repository structure and project scaffolding
- Brand identity: Portunus platform, Pratihar policy engine, Chitragupta audit log
- Architecture decision records (ADRs)
- GitHub Actions CI/CD workflows
- Contributing guide, Security policy, Code of Conduct
- Docker Compose and environment configuration scaffolding

---

## [0.1.0] — Planned Q1 2027

### Added
- Core MCP/SSE gateway server
- Multi-tenant data model (Organisation → Project → Namespace)
- API key authentication
- Pratihar: basic RBAC engine
- Chitragupta: append-only PostgreSQL audit log
- Docker Compose deployment
- Dashboard MVP (React + TypeScript)
- CLI tool (`portunus`)
- Python and Node.js MCP runtime support is planned for v0.3.0; see the [detailed roadmap](docs/roadmap.md)

---

[Unreleased]: https://github.com/dineshaiacademy/portunus/compare/HEAD...HEAD
