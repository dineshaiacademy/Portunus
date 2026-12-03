# Portunus documentation

**Portunus, with Pratihar policies and Chitragupta audit.**

An open-source initiative by [Dinesh AI Academy](https://dineshaiacademy.com/).

## Start here

This repository is in its foundation phase. The documents describe the intended platform; runtime implementation and release-specific installation instructions will follow.

| Document | Purpose |
|---|---|
| [Project overview](../README.md) | Platform identity, scope, and current status. |
| [Architecture decision](architecture/ADR-001-platform-overview.md) | Boundaries between the gateway, policy engine, and audit log. |
| [Roadmap](roadmap.md) | Planned milestones, capabilities, and commercial direction. |
| [Deployment direction](deployment.md) | Planned environments and illustrative configuration. |
| [Brand guidelines](brand/README.md) | Naming, messaging, visual assets, and design tokens. |
| [Contributing](../CONTRIBUTING.md) | Contribution workflow and review requirements. |
| [Security policy](../SECURITY.md) | Private vulnerability reporting. |

## Component specifications

- [Portunus Core](../packages/portunus-core/README.md) — gateway and runtime layer.
- [Pratihar](../packages/pratihar/README.md) — policy engine: who can do what.
- [Chitragupta](../packages/chitragupta/README.md) — audit log: what happened.

## Documentation conventions

Use the approved component names and link technical claims to an implementation, release, or design proposal. Mark planned behavior clearly. Add installation instructions only when the corresponding artifacts can be built or obtained and the steps have been validated.
