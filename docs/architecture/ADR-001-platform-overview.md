# ADR-001: Platform Architecture Overview

**Status:** Accepted  
**Date:** 2026-12-03  
**Deciders:** Dinesh AI Academy core team

---

## Context

The emergence of the Model Context Protocol (MCP) creates a need for a production-grade platform to host, manage, and secure MCP servers and AI tool endpoints at scale — across multi-tenant environments with full auditability.

## Decision

Portunus is built as a **modular, three-tier platform**:

1. **Portunus Core** — The gateway and runtime manager. Handles MCP/SSE connections, REST API adaptation, tool routing, tenant isolation, and health management.

2. **Pratihar** — The policy engine. Enforces who can invoke which tool under what conditions. Implements RBAC, ABAC, and OPA-compatible policy evaluation.

3. **Chitragupta** — The audit log. Records every tool invocation, authentication event, and policy decision in an append-only, tamper-evident log.

## Rationale

- **Separation of concerns** — Gateway, policy, and audit are independently scalable and replaceable
- **Defence in depth** — Even if the gateway is compromised, Pratihar still enforces policy and Chitragupta still records everything
- **Brand identity** — The three-part brand (Roman god + two Indian guardian figures) reflects global appeal with Indian roots, targeting both global open-source community and Indian government/enterprise market

## Consequences

- Each component can be deployed standalone or as part of the full platform
- Independent versioning and release cycles per component
- Increased complexity vs. a monolith (accepted — necessary for enterprise trust)
