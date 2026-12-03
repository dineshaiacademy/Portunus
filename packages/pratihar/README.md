# Pratihar — The Policy Engine

**Pratihar** (Sanskrit: *the gatekeeper*) is Portunus's policy enforcement engine.

## Responsibilities

- Role-based access control (RBAC)
- Attribute-based access control (ABAC)
- OPA (Open Policy Agent) policy bundle support
- Real-time policy evaluation (sub-millisecond)
- Policy-as-code (store policies in Git)

## Policy Modes

| Mode | Description |
|------|-------------|
| `rbac` | Simple role → permission mapping |
| `abac` | Attribute-based rules (user, resource, environment attributes) |
| `opa` | Full OPA Rego policy language |

## Development

```bash
cd packages/pratihar
go run ./cmd/pratihar --config ../../portunus.yaml
```
