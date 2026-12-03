# Deployment direction

**Portunus — an open-source initiative by [Dinesh AI Academy](https://dineshaiacademy.com/).**

## Current state

This repository contains configuration and workflow scaffolding. It does not yet include the runtime, application directories, Dockerfiles, Helm chart, or binaries needed for a working deployment. A runnable quickstart will be published with a validated release.

The [environment template](../.env.example), [Compose file](../docker-compose.yml), and [Makefile](../Makefile) are planning artifacts. Their presence does not establish a supported installation.

## Planned deployment targets

| Environment | Intended approach |
|---|---|
| Developer laptop | Local binary and SQLite-backed development mode. |
| On-premises server | Docker Compose or bare-metal deployment. |
| AWS | EKS, ECS, and a possible serverless mode. |
| Google Cloud | GKE and Cloud Run. |
| Azure | AKS and Container Apps. |
| Kubernetes | Helm chart and Operator. |
| Air-gapped environments | Offline distribution and controlled dependencies. |

No environment in this table is currently validated by an implementation in this repository. Distribution through GHCR, Helm, Homebrew, winget, and an installation script remains a future release task. Documentation will link to those distribution channels when they are published and verified.

## Illustrative configuration

The following example retains the project's intended configuration shape. It is a design example, not a supported schema or an executable quickstart. The existing `portunus`, `pratihar`, `chitragupta`, and `PORTUNUS_*` identifiers remain the technical names.

```yaml
# Proposed portunus.yaml
server:
  host: "0.0.0.0"
  port: 8080
  tls:
    enabled: true
    cert: /etc/portunus/tls.crt
    key: /etc/portunus/tls.key

auth:
  providers:
    - type: oidc
      issuer: https://accounts.google.com
      client_id: "${GOOGLE_CLIENT_ID}"
    - type: api_key
      header: "X-API-Key"

pratihar:
  mode: rbac
  default_policy: deny
  policies_dir: ./policies/

chitragupta:
  backend: postgres
  dsn: "${DATABASE_URL}"
  retention_days: 365
  tamper_evident: true

tenants:
  - name: example-organisation
    plan: enterprise
    namespaces:
      - name: production
        isolation: strict

mcp_servers:
  - name: weather-tool
    runtime: python
    path: ./servers/weather
    replicas: 2
    env:
      OPENWEATHER_KEY: "${OPENWEATHER_KEY}"

rest_adapters:
  - name: internal-api
    base_url: "${INTERNAL_API_BASE_URL}"
    openapi: "${INTERNAL_API_OPENAPI_URL}"
    auth:
      type: oauth2
      token_url: "${INTERNAL_API_TOKEN_URL}"
```

Configuration options describe desired behavior; setting `tamper_evident` or `isolation: strict` does not itself implement or verify those properties. Each release must document supported options and test the behavior it claims.

[Roadmap](roadmap.md) · [Architecture](architecture/ADR-001-platform-overview.md) · [Platform overview](../README.md)
