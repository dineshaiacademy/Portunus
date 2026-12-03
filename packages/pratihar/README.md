# Pratihar

**The policy engine for [Portunus](../../README.md). Who can do what.**

An open-source initiative by [Dinesh AI Academy](https://dineshaiacademy.com/).

> **Foundation / pre-release.** This package currently contains design documentation. Policy modes and integrations are planned; no runnable policy engine or performance benchmark is included yet.

## Role in the platform

Pratihar is the policy component within Portunus. It is designed to evaluate access rules before [Portunus Core](../portunus-core/README.md) routes a tool request. [Chitragupta](../chitragupta/README.md) is the companion audit component, intended to record the decision and resulting activity.

## Planned responsibilities

- Role-based access control (RBAC).
- Attribute-based access control (ABAC).
- Open Policy Agent (OPA) policy bundle support.
- Policy evaluation in the request path.
- Policies stored and reviewed in Git.

## Planned policy modes

| Mode | Description |
|------|-------------|
| `rbac` | Map roles to permissions. |
| `abac` | Evaluate user, resource, and environment attributes. |
| `opa` | Evaluate policies written in OPA's Rego language. |

## Development direction

The [platform roadmap](../../README.md#roadmap) starts with basic RBAC before adding ABAC and OPA integration. See the [architecture overview](../../docs/architecture/ADR-001-platform-overview.md) for the proposed relationship between the gateway, policy engine, and audit log.

[Platform overview](../../README.md) · [Brand guidelines](../../docs/brand/README.md)
