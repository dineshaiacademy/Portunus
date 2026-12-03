# ADR-001: Platform Architecture Overview

**Status:** Accepted  
**Date:** 2026-12-03  
**Deciders:** Dinesh AI Academy core team

## Context

Model Context Protocol (MCP) servers and AI tool endpoints need a consistent approach to hosting, connectivity, access control, and audit across multi-tenant environments.

[Portunus](../../README.md) is the parent platform, an open-source initiative by [Dinesh AI Academy](https://dineshaiacademy.com/). Its brand family is **Portunus, with Pratihar policies and Chitragupta audit.**

> This is an accepted architecture decision for a project at the foundation / pre-release stage. Acceptance records the intended design; it does not establish that the components or security properties have been implemented or validated.

## Decision

Adopt a modular architecture with three components within the Portunus platform:

1. **[Portunus Core](../../packages/portunus-core/README.md)** — The gateway and runtime manager. Its planned responsibilities are MCP/SSE connections, REST API adaptation, tool routing, tenant isolation, and health management. It supports the platform's purpose: host, connect, control, and deploy anywhere.

2. **[Pratihar](../../packages/pratihar/README.md)** — The policy engine: **who can do what**. It is designed to determine who may invoke a tool and under which conditions, with RBAC, ABAC, and OPA-compatible policy evaluation.

3. **[Chitragupta](../../packages/chitragupta/README.md)** — The audit log: **what happened**. It is designed to record tool invocations, authentication events, and policy decisions in an append-only log, with tamper-evident integrity checks planned.

## Rationale

- **Separation of concerns:** Independent gateway, policy, and audit components allow each responsibility to evolve, scale, or be replaced without redefining the platform.
- **Defence in depth:** Separate policy and audit responsibilities are intended to reduce dependence on the gateway as a single trust boundary. Resilience to gateway compromise is a design objective that requires threat modeling, implementation controls, and validation; separation alone does not guarantee enforcement or complete records.
- **Brand identity:** Portunus leads as the global platform name. Pratihar and Chitragupta retain the family's Indian roots as component names. Dinesh AI Academy endorses the entire platform. See the [brand guidelines](../brand/README.md) for consistent naming and presentation.

## Consequences

- Components are intended to support standalone deployment or deployment together as the full platform.
- Independent versioning and release cycles are part of the design.
- Component boundaries introduce integration and operational complexity compared with a monolith; this tradeoff is accepted to support clear responsibilities.
- Interfaces, failure behavior, access controls, and audit delivery guarantees must be defined and tested during implementation.
