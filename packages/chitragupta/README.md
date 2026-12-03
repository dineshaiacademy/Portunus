# Chitragupta — The Audit Log

**Chitragupta** (Sanskrit: *the divine record-keeper*) is Portunus's immutable audit and observability system.

## Responsibilities

- Append-only audit log for every tool call, auth event, and policy decision
- Tamper-evident log chain (Merkle-tree based)
- OpenTelemetry native integration (traces, metrics, logs)
- Pluggable storage backends
- Compliance report generation

## Backends

| Backend | Use Case |
|---------|---------|
| `postgres` | Default, development + production |
| `clickhouse` | High-throughput, analytics |
| `s3` | Long-term archival |
| `stdout` | Development / debugging |

## Development

```bash
cd packages/chitragupta
go run ./cmd/chitragupta --config ../../portunus.yaml
```
