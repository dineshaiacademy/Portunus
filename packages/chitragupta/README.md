# Chitragupta

**The audit log for [Portunus](../../README.md). What happened.**

An open-source initiative by [Dinesh AI Academy](https://dineshaiacademy.com/).

> **Foundation / pre-release.** This package currently contains design documentation. Audit storage, integrity checks, and observability integrations are planned capabilities; they are not implemented or certified by this documentation.

## Role in the platform

Chitragupta is the audit component within Portunus. It is designed to record activity from [Portunus Core](../portunus-core/README.md) and access decisions from [Pratihar](../pratihar/README.md), so operators can trace tool use, authentication events, and policy outcomes.

## Planned responsibilities

- Append-only records for tool calls, authentication events, and policy decisions.
- A tamper-evident log chain using Merkle-tree techniques.
- OpenTelemetry integration for traces, metrics, and logs.
- Pluggable storage backends.
- Audit exports to support evidence review and reporting.

## Planned backends

| Backend | Use Case |
|---------|---------|
| `postgres` | Initial persistent audit storage. |
| `clickhouse` | Analytics and higher-volume querying. |
| `s3` | Long-term archival. |
| `stdout` | Development and debugging. |

## Development direction

The [platform roadmap](../../README.md#roadmap) begins with PostgreSQL audit storage, followed by integrity verification, observability, and additional backends. Retention and compliance requirements must be addressed by each implementation and deployment.

[Platform overview](../../README.md) · [Brand guidelines](../../docs/brand/README.md)
