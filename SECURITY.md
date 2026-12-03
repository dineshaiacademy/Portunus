# Security Policy

## Supported Versions

| Version | Supported |
|---------|-----------|
| `main` (dev) | ✅ Latest fixes applied immediately |
| `0.x.x` (stable) | ✅ Security patches backported |
| `< 0.1.0` | ❌ Unsupported |

---

## Reporting a Vulnerability

**Please do not report security vulnerabilities through public GitHub issues.**

Security is the foundation of Portunus — a gateway platform trusted to control AI agent access to sensitive tools and data. We take every security report seriously and respond within **48 hours**.

### How to Report

**Email:** security@portunus.dev (or via [Dinesh AI Academy](https://dineshaiacademy.com/contact))

**Encryption:** Use our PGP key (fingerprint published at [portunus.dev/pgp](https://portunus.dev/pgp)) for sensitive disclosures.

**Include in your report:**
- Description of the vulnerability and its impact
- Affected component(s): `portunus-core`, `pratihar`, `chitragupta`, `dashboard`, `cli`
- Steps to reproduce (proof-of-concept code is welcome)
- Suggested fix, if you have one
- Your name / handle for credit in the advisory (or request anonymous disclosure)

### Response Timeline

| Milestone | Target SLA |
|-----------|-----------|
| Initial acknowledgement | 48 hours |
| Severity assessment | 5 business days |
| Fix development | 14 days (critical), 30 days (high), 90 days (medium/low) |
| Public disclosure | Coordinated with reporter |

---

## Security Architecture

Portunus is designed with a **defence-in-depth** approach:

### Authentication & Authorization
- All API endpoints require authentication (OAuth 2.1, OIDC, API key)
- Pratihar enforces policy on every request — default-deny
- Tokens are short-lived and rotatable

### Transport Security
- Mutual TLS (mTLS) between all internal components
- TLS 1.3 minimum for external connections
- Certificate rotation without downtime

### Audit & Tamper Evidence
- Chitragupta writes an append-only audit log
- Merkle-tree chaining ensures log tamper-evidence
- Log integrity can be cryptographically verified

### Secrets Management
- No secrets in environment variables in production — use Vault / cloud secret managers
- Encryption at rest for all sensitive data (AES-256-GCM)

### Supply Chain
- SBOM (Software Bill of Materials) generated for every release
- Dependencies scanned with `govulncheck`, `npm audit`, and Dependabot
- Signed container images (Sigstore/Cosign)
- Reproducible builds

---

## Security Advisories

Published advisories will appear at [github.com/dineshaiacademy/portunus/security/advisories](https://github.com/dineshaiacademy/portunus/security/advisories).

---

## Bug Bounty

We plan to launch a formal bug bounty programme with the v1.0.0 release. In the meantime, we acknowledge all reporters in our Hall of Fame and may offer bounties at our discretion for critical findings.

---

*Thank you for helping keep Portunus and its users safe.*
