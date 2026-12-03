# Portunus Core

**The gateway and runtime foundation of [Portunus](../../README.md).**

An open-source initiative by [Dinesh AI Academy](https://dineshaiacademy.com/).

> **Foundation / pre-release.** This package currently contains design documentation. The responsibilities below are planned; runnable components and installation instructions will follow implementation.

## Role in the platform

Portunus is the platform for hosting, connecting, controlling, and deploying AI tools. Portunus Core is its gateway and runtime layer: it is designed to route requests and manage tools, with [Pratihar](../pratihar/README.md) deciding who can do what and [Chitragupta](../chitragupta/README.md) recording what happened.

## Planned responsibilities

- **Transport:** MCP/SSE request handling and TLS termination.
- **Routing:** Tenant-aware request routing to registered tools.
- **Runtime management:** MCP server startup, health checks, and restart handling.
- **API adaptation:** REST API endpoints exposed as MCP tools.
- **Usage controls:** Rate limiting and quota enforcement.

## Design and configuration

See the [platform architecture](../../docs/architecture/ADR-001-platform-overview.md) for the proposed system design and [environment template](../../.env.example) for configuration scaffolding. These describe the intended configuration; they do not establish a working runtime.

[Platform overview](../../README.md) · [Brand guidelines](../../docs/brand/README.md)
