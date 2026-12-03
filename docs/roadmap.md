# Portunus roadmap

**Portunus, with Pratihar policies and Chitragupta audit.**

An open-source initiative by [Dinesh AI Academy](https://dineshaiacademy.com/).

The milestones below preserve the project's planning sequence. Dates are targets, not release commitments. Unchecked items describe planned work; they are not available capabilities or certifications.

## v0.1.0 · Foundation — Q1 2027

- [x] Repository structure and component specifications.
- [ ] Core gateway with MCP/SSE support.
- [ ] Multi-tenant data model: organisation → project → namespace.
- [ ] API key authentication.
- [ ] Pratihar: basic role-based access control.
- [ ] Chitragupta: append-only PostgreSQL audit storage.
- [ ] Working Docker Compose deployment.
- [ ] Dashboard MVP.

## v0.2.0 · Policy and security — Q2 2027

- [ ] Pratihar: attribute-based policies and OPA integration.
- [ ] OAuth 2.1, OIDC, and SAML integration.
- [ ] Mutual TLS between components.
- [ ] Secrets manager integration: Vault, AWS, and GCP.
- [ ] Rate limiting and quota management.

## v0.3.0 · REST adaptation and runtimes — Q3 2027

- [ ] OpenAPI 3.x REST API to MCP tool adapter.
- [ ] Python, Node.js, and Go runtimes.
- [ ] Hot-reload tool deployment.
- [ ] gRPC transport.
- [ ] Kubernetes Operator and Helm chart.

## v0.4.0 · Audit and observability — Q4 2027

- [ ] Chitragupta: Merkle-tree log integrity verification.
- [ ] OpenTelemetry integration.
- [ ] Audit exports for evidence review and reporting.
- [ ] ClickHouse and S3 audit backends.
- [ ] Real-time monitoring dashboard.

## v1.0.0 · Production readiness — 2028

- [ ] Operational hardening and documented deployment validation.
- [ ] Portunus Cloud managed hosting.
- [ ] Enterprise support tier.
- [ ] Validated integrations marketplace.
- [ ] Air-gapped deployment bundle.

## Platform direction

### Host and connect

The long-term design covers MCP runtimes across Python, Node.js, Go, Rust, Java, .NET, and Ruby. Proposed deployment methods include container images, Git-based workflows, and function registration. Each runtime and transport needs implementation and validation before it can be listed as supported.

The REST adapter direction includes OpenAPI 3.x, Swagger 2.x, manual registration, schema inference, and request/response transformation. JSONata, JQ, and WASM are candidate transformation approaches.

### Control access with Pratihar

The design separates organisations, projects, and namespaces, with tool-level and tenant-level policies. Shared clusters and dedicated runtime pools are potential deployment models. Network, data, and runtime isolation are engineering objectives to verify.

Policies should be reviewable in Git. Performance targets, identity-provider coverage, secrets integrations, and security guarantees require implementation evidence and benchmarks.

The broader security direction includes input validation, sandboxed tool execution, dependency vulnerability tracking, automated software bills of materials (SBOMs), and Azure Key Vault integration alongside Vault, AWS, and GCP secrets services. These remain planned work without additional milestone commitments.

### Record activity with Chitragupta

The design calls for tool, authentication, and policy events, with append-only storage and later tamper-evidence mechanisms. PostgreSQL is the initial backend; ClickHouse, S3, BigQuery, and Elasticsearch are longer-term storage or analytics options. OpenTelemetry is the intended observability integration.

Audit exports may help an organisation prepare evidence for its own review obligations. A reporting format does not establish regulatory compliance or certification for the platform or a deployment.

### Deploy across environments

The planned direction includes local development, on-premises infrastructure, public clouds, Kubernetes, and air-gapped environments. See [deployment direction](deployment.md). Government and enterprise needs inform the design; procurement eligibility and operational suitability require independent validation.

## Intended use cases

| Use case | Platform objective |
|---|---|
| Enterprise tool hub | Give agents a governed entry point to internal tools and APIs. |
| Multi-tenant SaaS | Separate customer tools and access rules within an operating model. |
| Government and regulated environments | Support deployment control, audit evidence, and isolation requirements. |
| Developer productivity | Use a consistent tool-routing model from local work to deployment. |
| Agent orchestration | Provide a tool layer for agent frameworks and custom agents. |

## Commercial direction

The repository is distributed under the [Apache License 2.0](../LICENSE). The original business direction includes Community, Pro, Enterprise, and Government offerings, with possible managed hosting, support, identity integrations, reporting, and service agreements.

These are proposed offerings. Availability, pricing, service levels, and commercial terms have not been established by this repository. Contact [Dinesh AI Academy](https://dineshaiacademy.com/) for current information.

[Back to the platform](../README.md) · [Documentation](README.md)
