# Portunus Core

The gateway and runtime manager component of the Portunus platform.

## Responsibilities

- MCP/SSE transport handling
- Multi-tenant request routing
- MCP server lifecycle management (spawn, health-check, restart)
- REST API → MCP tool adapter
- Rate limiting and quota enforcement
- TLS termination

## Development

```bash
cd packages/portunus-core
go run ./cmd/portunus --config ../../portunus.yaml --dev
```

## Configuration

See root `portunus.yaml` and `.env.example`.
