<div align="center">

<img src="assets/portunus-logo.svg" alt="Portunus" width="720"/>

<br/>

# Portunus

**Universal MCP Gateway & AI Tool Platform**

An open-source initiative by **[Dinesh AI Academy](https://dineshaiacademy.com)**.

*Connect. Govern. Scale.*

[![Dinesh AI Academy](https://img.shields.io/badge/Dinesh%20AI%20Academy-Skills%20Today.%20Lead%20Tomorrow.-101827?style=flat-square)](https://dineshaiacademy.com)

*Host any MCP server. Register any REST API. Deploy anywhere.*

<br/>

[![License](https://img.shields.io/badge/License-Apache%202.0-7C3AED?style=for-the-badge&logo=apache)](LICENSE)
[![GitHub Stars](https://img.shields.io/github/stars/dineshaiacademy/portunus?style=for-the-badge&logo=github&color=4F46E5)](https://github.com/dineshaiacademy/portunus/stargazers)
[![GitHub Issues](https://img.shields.io/github/issues/dineshaiacademy/portunus?style=for-the-badge&logo=github&color=C026D3)](https://github.com/dineshaiacademy/portunus/issues)
[![Discord](https://img.shields.io/badge/Discord-Join%20Community-5865F2?style=for-the-badge&logo=discord)](https://discord.gg/portunus)
[![Documentation](https://img.shields.io/badge/Docs-portunus.dev-F59E0B?style=for-the-badge&logo=gitbook)](https://docs.portunus.dev)

<br/>

> **Portunus** — Roman god of ports, gates, and passages.
> *The guardian that opens the right doors to the right agents.*

<br/>

```
Portunus   →  The Platform   (host, connect, control, deploy anywhere)
 ├─ Pratihar  →  Policy Engine  (who can do what, enforced at the gate)
 └─ Chitragupta  →  Audit Log  (what happened, when, by whom — forever)
```

<br/>

**[Quickstart](#-quickstart) · [Architecture](#-architecture) · [Documentation](https://docs.portunus.dev) · [Contributing](#-contributing) · [Roadmap](#-roadmap)**

</div>

---

## Project overview

> **Development status:** Foundation / pre-release. The capabilities, deployment examples and commercial offerings below describe the project vision and roadmap; availability is not yet verified.

Portunus is an **open-source platform designed for production-grade AI infrastructure** for hosting, managing, and securing [Model Context Protocol (MCP)](https://modelcontextprotocol.io) servers and AI tool endpoints — deployable anywhere from a developer laptop to a hyperscale cloud.

It solves the core operational problem of the AI-native era: **how do you safely, reliably, and auditably expose tools and data to AI agents at scale?**

### The Three Pillars

| Component | Sanskrit Meaning | Role |
|-----------|-----------------|------|
| 🏛️ **Portunus Core** | *The Port* | Gateway, routing, MCP hosting, REST→Tool adapter |
| ⚖️ **Pratihar** | *The Gatekeeper* | Policy engine — RBAC, ABAC, OPA-compatible |
| 📜 **Chitragupta** | *The Divine Record-Keeper* | Immutable audit log, observability, compliance |

---

## 🚀 Quickstart

### Docker (Fastest)

```bash
# Pull and run Portunus
docker run -d \
  -p 8080:8080 \
  -p 9090:9090 \
  -e PORTUNUS_SECRET=your-secret-key \
  --name portunus \
  ghcr.io/dineshaiacademy/portunus:latest

# Check health
curl http://localhost:8080/health
```

### Docker Compose (Recommended)

```bash
git clone https://github.com/dineshaiacademy/portunus.git
cd portunus
cp .env.example .env
docker compose up -d
```

Open **http://localhost:8080** to access the Portunus dashboard.

### Kubernetes / Helm

```bash
helm repo add portunus https://charts.portunus.dev
helm repo update
helm install portunus portunus/portunus \
  --namespace portunus-system \
  --create-namespace \
  --values values.yaml
```

### Binary (Linux / macOS / Windows)

```bash
# macOS (Homebrew)
brew install dineshaiacademy/tap/portunus

# Linux
curl -sSL https://install.portunus.dev | sh

# Windows (winget)
winget install DineshAIAcademy.Portunus
```

---

## 🌟 Key Features

### 🔌 Universal MCP Hosting
- **Any language** — Python, Node.js, Go, Rust, Java, .NET, Ruby — if it speaks MCP, Portunus hosts it
- **Instant deployment** — Git push, Docker image, or inline function registration
- **Hot reload** — Update tools without downtime

### 🔄 REST API → AI Tool Adapter
- Register any REST API (OpenAPI 3.x, Swagger 2.x, or manual) and expose it as an MCP tool
- Automatic schema inference and tool description generation
- Request/response transformation with JSONata, JQ, or WASM filters

### 🏢 Multi-Tenant Architecture
- **Organisations → Projects → Namespaces** hierarchy
- Full tenant isolation at the network, data, and runtime level
- Shared clusters or dedicated runtime pools per tenant

### ⚖️ Pratihar — Policy Engine
- Attribute-based access control (ABAC) with an OPA-compatible policy language
- Role-based access control (RBAC) with fine-grained permission scopes
- Tool-level, namespace-level, and organisation-level policies
- Real-time policy evaluation with sub-millisecond latency
- Policy-as-code — store policies in Git, audit changes like code

### 📜 Chitragupta — Audit & Observability
- **Immutable audit log** — every tool call, auth event, policy decision recorded
- Tamper-evident log chain (Merkle-tree based)
- OpenTelemetry native — traces, metrics, logs out of the box
- Pluggable backends — PostgreSQL, ClickHouse, S3, BigQuery, Elasticsearch
- Compliance exports — SOC 2, ISO 27001, GDPR-ready report formats

### 🔐 Security-First Design
- **Zero-trust networking** — mutual TLS between all components
- OAuth 2.1 / OIDC / SAML 2.0 / API key authentication
- Secrets management — Vault, AWS Secrets Manager, GCP Secret Manager, Azure Key Vault
- Input validation and sandboxed tool execution
- CVE-tracked dependencies with automated SBOM generation

### 🌍 Deploy Anywhere
| Environment | Support |
|-------------|---------|
| 💻 Developer laptop | ✅ Single binary, SQLite mode |
| 🏢 On-premises server | ✅ Docker Compose / bare metal |
| ☁️ AWS | ✅ EKS, ECS, Lambda (serverless mode) |
| ☁️ GCP | ✅ GKE, Cloud Run |
| ☁️ Azure | ✅ AKS, Container Apps |
| ☸️ Any Kubernetes | ✅ Helm chart + Operator |
| 🇮🇳 NIC Cloud / MeitY | ✅ Air-gapped, on-prem ready |

---

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    PORTUNUS PLATFORM                         │
│                                                             │
│  ┌─────────────┐    ┌──────────────┐    ┌───────────────┐  │
│  │   AI Agent  │    │  Developer   │    │  Admin / Ops  │  │
│  │  (Claude,   │    │  (SDK / CLI) │    │  (Dashboard)  │  │
│  │  GPT, etc.) │    │              │    │               │  │
│  └──────┬──────┘    └──────┬───────┘    └───────┬───────┘  │
│         │                  │                    │           │
│  ───────┴──────────────────┴────────────────────┴────────   │
│                     API Gateway Layer                        │
│         MCP/SSE    REST/JSON    gRPC    WebSocket            │
│  ───────────────────────────────────────────────────────    │
│                                                              │
│  ┌─────────────────────────────────────────────────────┐    │
│  │               PORTUNUS CORE                         │    │
│  │  ┌──────────┐  ┌──────────┐  ┌────────────────┐    │    │
│  │  │  Router  │  │  Tool    │  │  REST → MCP    │    │    │
│  │  │  Engine  │  │  Registry│  │  Adapter       │    │    │
│  │  └──────────┘  └──────────┘  └────────────────┘    │    │
│  │  ┌──────────┐  ┌──────────┐  ┌────────────────┐    │    │
│  │  │  Runtime │  │  Health  │  │  Multi-Tenant  │    │    │
│  │  │  Manager │  │  Monitor │  │  Isolation     │    │    │
│  │  └──────────┘  └──────────┘  └────────────────┘    │    │
│  └───────────────────────┬─────────────────────────────┘    │
│                          │                                   │
│          ┌───────────────┼───────────────┐                  │
│          ▼               ▼               ▼                  │
│  ┌───────────────┐ ┌──────────┐ ┌───────────────┐          │
│  │   PRATIHAR    │ │  State   │ │  CHITRAGUPTA  │          │
│  │  Policy Engine│ │  Store   │ │   Audit Log   │          │
│  │  RBAC / ABAC  │ │ (Postgres│ │  Immutable    │          │
│  │  OPA-compat.  │ │ / SQLite)│ │  Merkle Chain │          │
│  └───────────────┘ └──────────┘ └───────────────┘          │
│                                                              │
│  ┌─────────────────────────────────────────────────────┐    │
│  │            HOSTED MCP SERVERS / TOOLS               │    │
│  │   Python │ Node.js │ Go │ Rust │ Java │ .NET │ ...  │    │
│  └─────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
```

### Data Flow: Tool Call

```
Agent → [1] Auth & Rate-Limit → [2] Pratihar (Policy Check)
      → [3] Tool Router → [4] MCP Server / REST Adapter
      → [5] Response → [6] Chitragupta (Audit Write)
      → Agent
```

---

## 📦 Repository Structure

```
portunus/
├── packages/
│   ├── portunus-core/      # Gateway, router, runtime manager
│   ├── pratihar/           # Policy engine (RBAC/ABAC/OPA)
│   └── chitragupta/        # Audit log & observability
├── apps/
│   ├── dashboard/          # Web UI (React + TypeScript)
│   ├── cli/                # portunus CLI tool
│   └── api-server/         # Main API server
├── deploy/
│   ├── docker/             # Dockerfiles
│   ├── kubernetes/         # Raw K8s manifests
│   └── helm/               # Helm chart
├── docs/
│   ├── architecture/       # Architecture decision records (ADRs)
│   ├── guides/             # How-to guides
│   └── api/                # API reference
├── examples/
│   ├── python-mcp-server/
│   ├── nodejs-mcp-server/
│   ├── rest-api-adapter/
│   └── multi-tenant-demo/
├── .github/
│   ├── workflows/          # CI/CD pipelines
│   └── ISSUE_TEMPLATE/     # Issue templates
├── CHANGELOG.md
├── CONTRIBUTING.md
├── CODE_OF_CONDUCT.md
├── SECURITY.md
└── LICENSE                 # Apache 2.0
```

---

## 🎯 Use Cases

### 1. Enterprise AI Tool Hub
Centralise all internal tools and APIs into a single, governed gateway that all AI agents in your organisation can safely access.

### 2. SaaS AI Platform
Build a multi-tenant platform where your customers can plug in their own tools, with Portunus handling auth, policy, and billing hooks.

### 3. Government & Regulated Industries
Air-gapped, on-premises deployment with Chitragupta's tamper-evident audit log for CERT-In, DPDPA, GDPR, SOC 2, and ISO 27001 compliance.

### 4. Developer Productivity
Local-first mode — run Portunus on your laptop as a personal tool router during development, then promote the same config to production.

### 5. AI Agent Orchestration
Use Portunus as the tool-layer backbone for multi-agent systems (LangGraph, CrewAI, AutoGen, Claude, etc.) with centralized observability.

---

## 🔧 Configuration Example

```yaml
# portunus.yaml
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
  mode: rbac          # rbac | abac | opa
  default_policy: deny
  policies_dir: ./policies/

chitragupta:
  backend: postgres   # postgres | clickhouse | s3 | stdout
  dsn: "${DATABASE_URL}"
  retention_days: 365
  tamper_evident: true

tenants:
  - name: acme-corp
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
  - name: crm-api
    base_url: https://api.salesforce.com
    openapi: https://api.salesforce.com/openapi.json
    auth:
      type: oauth2
      token_url: "${SF_TOKEN_URL}"
```

---

## 🛣️ Roadmap

### v0.1.0 — Foundation _(Q1 2027)_
- [x] Repository & project structure
- [ ] Core gateway with MCP/SSE support
- [ ] Multi-tenant data model (org → project → namespace)
- [ ] API key authentication
- [ ] Pratihar: basic RBAC
- [ ] Chitragupta: append-only audit log (PostgreSQL)
- [ ] Docker Compose deployment
- [ ] Dashboard MVP

### v0.2.0 — Policy & Security _(Q2 2027)_
- [ ] Pratihar: ABAC with OPA integration
- [ ] OAuth 2.1 / OIDC / SAML 2.0
- [ ] Mutual TLS between components
- [ ] Secrets manager integration (Vault, AWS, GCP)
- [ ] Rate limiting & quota management

### v0.3.0 — REST Adapter & Languages _(Q3 2027)_
- [ ] REST API → MCP tool adapter (OpenAPI 3.x)
- [ ] Python, Node.js, Go runtime support
- [ ] Hot-reload tool deployment
- [ ] gRPC transport support
- [ ] Kubernetes Operator + Helm chart

### v0.4.0 — Observability & Compliance _(Q4 2027)_
- [ ] Chitragupta: Merkle-tree tamper-evident chain
- [ ] OpenTelemetry native integration
- [ ] Compliance report generation (SOC 2, GDPR)
- [ ] ClickHouse & S3 audit backends
- [ ] Real-time monitoring dashboard

### v1.0.0 — Production Ready _(2028)_
- [ ] Portunus Cloud (hosted SaaS)
- [ ] Enterprise support tier
- [ ] Certified integrations marketplace
- [ ] Government-ready air-gapped bundle

---

## 💼 Business Model

Portunus is **open-source forever** (Apache 2.0) with a commercial layer:

| Tier | Target | Pricing |
|------|--------|---------|
| **Community** | Individuals, startups | Free forever |
| **Pro** | Growing teams | Per-seat SaaS |
| **Enterprise** | Large orgs, regulated industries | Contract |
| **Government** | Public sector, NIC, MeitY | Air-gapped license |

Commercial features include: SSO, priority support, compliance packs, SLA guarantees, managed cloud hosting.

---

## 🤝 Contributing

We welcome contributions of all kinds — code, docs, bug reports, design, and ideas.

```bash
# Fork and clone
git clone https://github.com/YOUR_USERNAME/portunus.git
cd portunus

# Install dependencies (requires Node.js 20+, Go 1.22+)
make install

# Run tests
make test

# Start local development
make dev
```

Please read our **[Contributing Guide](CONTRIBUTING.md)** and **[Code of Conduct](CODE_OF_CONDUCT.md)** before submitting your first PR.

### Ways to Contribute
- 🐛 [Report bugs](https://github.com/dineshaiacademy/portunus/issues/new?template=bug_report.md)
- 💡 [Request features](https://github.com/dineshaiacademy/portunus/issues/new?template=feature_request.md)
- 📖 [Improve documentation](docs/)
- 🔌 [Add a new MCP runtime adapter](docs/guides/adding-runtimes.md)
- 🌐 [Translate to your language](docs/guides/i18n.md)

---

## 🛡️ Security

Security is our highest priority. If you discover a vulnerability, please **do not open a public issue**. See our **[Security Policy](SECURITY.md)** for responsible disclosure instructions.

---

## 📄 License

Portunus is licensed under the **[Apache License 2.0](LICENSE)**.

```
Copyright 2026 Dinesh AI Academy

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0
```

---

## 🙏 Acknowledgements

An open-source engineering initiative by [Dinesh AI Academy](https://dineshaiacademy.com), welcoming contributions from the global developer community.

**Skills Today. Lead Tomorrow.**

**Portunus** draws its name from the Roman god of ports and passages — the guardian who holds the key to every gate. The sub-brands honour India's guardian traditions: **Pratihar** (the gatekeeper) and **Chitragupta** (the divine record-keeper).

---

<div align="center">

**[Website](https://dineshaiacademy.com) · [Documentation](https://docs.portunus.dev) · [Discord](https://discord.gg/portunus) · [Twitter/X](https://x.com/dineshaiacademy)**

<br/>

Made with ❤️ in India 🇮🇳 · Open to the World 🌍

<img src="assets/portunus-icon.svg" width="48" alt="Portunus"/>

*The port for every agent. The key to every tool.*

</div>
