<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/portunus-hero.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/portunus-hero-light.svg">
  <img src="assets/portunus-hero.svg" alt="Portunus. The port for every agent. The key to every tool. An open-source initiative by Dinesh AI Academy, with Pratihar policies and Chitragupta audit." width="1280">
</picture>

# Portunus

**The port for every agent. The key to every tool.**

Universal MCP Gateway & AI Tool Platform

**Portunus, with Pratihar policies and Chitragupta audit.**

An open-source initiative by **[Dinesh AI Academy](https://dineshaiacademy.com/)**.

[![Apache 2.0 license](https://img.shields.io/badge/license-Apache_2.0-10233F?style=flat-square&labelColor=0A1730)](LICENSE)
[![Project status: foundation](https://img.shields.io/badge/status-foundation-FBBF24?style=flat-square&labelColor=0A1730)](#project-status)
[![Dinesh AI Academy](https://img.shields.io/badge/by-Dinesh_AI_Academy-10233F?style=flat-square&labelColor=0A1730)](https://dineshaiacademy.com/)

[Overview](#overview) · [Brand family](#brand-family) · [Documentation](docs/README.md) · [Roadmap](#roadmap) · [Contribute](CONTRIBUTING.md)

</div>

---

## Overview

Portunus is an open-source project for a universal [Model Context Protocol (MCP)](https://modelcontextprotocol.io/) gateway and AI tool platform. The architecture brings together tool hosting and connectivity, **Pratihar policies**, and **Chitragupta audit**.

The goal is a consistent way to expose tools to AI agents, decide who can use them, and record what happened, across local, on-premises, and cloud environments.

**Host. Connect. Control. Deploy anywhere.**

## Project status

**Foundation / pre-release.** This repository currently contains component specifications, architecture records, project workflows, and configuration scaffolding. Runtime components are not implemented yet. Capabilities and deployment targets below describe the planned platform; see the [roadmap](docs/roadmap.md) for the intended sequence.

## Brand family

One platform. Two named components. A shared identity with global ambition and Indian roots.

| Identity | Responsibility | In plain language |
|---|---|---|
| **Portunus** | The platform | Host, connect, control, deploy anywhere. |
| ↳ **[Pratihar](packages/pratihar/README.md)** | The policy engine | Who can do what. |
| ↳ **[Chitragupta](packages/chitragupta/README.md)** | The audit log | What happened. |

[**Portunus Core**](packages/portunus-core/README.md) is the planned gateway and runtime layer within the platform. **Dinesh AI Academy** is the parent brand and project steward.

### Portunus · Host and connect

The gateway is designed to bring MCP servers and REST API tools into one operating model: registration, routing, runtime management, health checks, and tenant-aware access.

### Pratihar · Control access

The policy engine is designed to evaluate who can invoke a tool and under what conditions. The roadmap begins with role-based access control and extends to attribute-based rules and Open Policy Agent integration.

### Chitragupta · Record activity

The audit log is designed to capture tool calls, authentication events, and policy decisions. The roadmap begins with append-only PostgreSQL storage, followed by integrity verification and observability integrations.

## Architecture

The intended request path connects the platform's three responsibilities:

```mermaid
flowchart TD
    Agent["AI agent"] --> Gateway["Portunus gateway"]
    Gateway --> Policy{"Pratihar policy decision"}
    Policy -->|Allow| Tools["MCP server or REST tool"]
    Policy -->|Deny| Denied["Access denied"]
    Tools --> Result["Tool response"]
    Gateway -. Authentication events .-> Audit["Chitragupta audit log"]
    Policy -. Policy decisions .-> Audit
    Tools -. Tool activity .-> Audit
```

This diagram describes the target architecture. Read [ADR-001](docs/architecture/ADR-001-platform-overview.md) for the design decision and [component specifications](docs/README.md#component-specifications) for each component's scope.

## Explore the project

```bash
git clone https://github.com/dineshaiacademy/Portunus.git
cd Portunus
```

Start with the [documentation index](docs/README.md), review the [architecture](docs/architecture/ADR-001-platform-overview.md), and choose a component to help build. The repository is ready for design, documentation, and implementation contributions; a runnable quickstart will follow the first working release.

| Resource | What you will find |
|---|---|
| [Architecture](docs/architecture/ADR-001-platform-overview.md) | Gateway, policy, and audit boundaries. |
| [Portunus Core](packages/portunus-core/README.md) | Gateway and runtime responsibilities. |
| [Pratihar](packages/pratihar/README.md) | Policy modes and access decisions. |
| [Chitragupta](packages/chitragupta/README.md) | Audit events, storage, and integrity plans. |
| [Deployment direction](docs/deployment.md) | Planned targets and illustrative configuration. |
| [Brand guidelines](docs/brand/README.md) | Approved names, messaging, artwork, colors, and typography. |
| [Contributing](CONTRIBUTING.md) | How to propose and review a change. |

## Roadmap

The roadmap follows the original project milestones. Dates are planning targets; completion is tracked by implementation and validation.

| Milestone | Target | Planned focus |
|---|---|---|
| **v0.1 · Foundation** | Q1 2027 | MCP/SSE gateway, API keys, basic Pratihar RBAC, PostgreSQL audit, dashboard, and Docker Compose. |
| **v0.2 · Policy and security** | Q2 2027 | ABAC/OPA, identity providers, mutual TLS, secrets, rate limits, and quotas. |
| **v0.3 · Connectivity** | Q3 2027 | REST adaptation, language runtimes, hot reload, gRPC, and Kubernetes tooling. |
| **v0.4 · Observability** | Q4 2027 | Audit integrity, OpenTelemetry, additional backends, and reporting. |
| **v1.0 · Production readiness** | 2028 | Operational hardening, managed hosting, enterprise support, and integration validation. |

See the [detailed roadmap](docs/roadmap.md) for planned capabilities and deployment ambitions.

## Contribute

Help shape Portunus through architecture, implementation, documentation, design, and practical use cases. Read the [contributing guide](CONTRIBUTING.md) and [code of conduct](CODE_OF_CONDUCT.md), then [open an issue](https://github.com/dineshaiacademy/Portunus/issues) to discuss your proposal.

For security concerns, follow the private reporting instructions in [SECURITY.md](SECURITY.md).

## License

Portunus is licensed under the [Apache License 2.0](LICENSE).

Copyright 2026 Dinesh AI Academy. Existing license and attribution terms apply.

---

<div align="center">

<img src="assets/dinesh-ai-academy-mark.svg" alt="Dinesh AI Academy" width="48">

**An open-source initiative by [Dinesh AI Academy](https://dineshaiacademy.com/).**

Skills Today. Lead Tomorrow.

**Portunus. The port for every agent. The key to every tool.**

[Academy](https://dineshaiacademy.com/) · [Documentation](docs/README.md) · [Brand assets](docs/brand/README.md#asset-library) · [Contribute](CONTRIBUTING.md)

</div>
