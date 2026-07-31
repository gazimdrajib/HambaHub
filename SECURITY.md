# Security Policy

## Reporting a Vulnerability

HambaHub takes security seriously. The platform processes financial transactions, personally identifiable information (NID, phone numbers), and government tax collection data for Bangladesh's livestock markets.

### Responsible Disclosure

If you discover a security vulnerability, please report it responsibly:

1. **Do NOT open a public GitHub issue.**
2. Email: security@hambahub.gov.bd
3. Include a detailed description of the vulnerability, reproduction steps, and potential impact.
4. You will receive an acknowledgment within 48 hours.
5. We will work with you to validate and remedicate the issue before any public disclosure.

### Security Contact

- **Security Team:** security@hambahub.gov.bd
- **PGP Key:** Available on request

## Security Architecture

HambaHub enforces security at every layer (Architecture §1.4, §19):

- **Zero-Trust:** mTLS 1.3 for all inter-service communication. X.509 certificates validated against a private Root CA.
- **PII Encryption:** NID and phone numbers encrypted at rest with AES-256-GCM. Blind HMAC index for uniqueness without exposing plaintext.
- **Key Management:** HashiCorp Vault with Cloud KMS as root of trust.
- **Immutable Audit Trail:** Append-only tables with cryptographic hash chaining. No UPDATE or DELETE permitted.
- **JWT Authentication:** All external API access secured via JWT through the Kong API Gateway.
- **RBAC Enforcement:** Role-based access control on every endpoint. Zone scoping for zonal admins. PII masking for non-master admins.

## Security Review Gates

The following gates must pass before any release reaches production (Playbook §8):

1. Static code analysis (all linters with zero errors)
2. Dependency vulnerability scan (Trivy — zero CRITICAL/HIGH)
3. Secret detection (GitGuardian — zero secrets in repo)
4. API security scan (OWASP ZAP baseline — zero high-risk alerts)
5. Authentication & authorization review (manual verification)
6. Encryption verification (TLS 1.3, AES-256-GCM, database at rest)
7. External penetration test (certified third-party, annual)
8. Audit trail integrity (hash chain validation)

## What NOT to Report

- Vulnerabilities in third-party dependencies — report to the upstream project
- Issues in staging or development environments that don't affect production
- Social engineering or physical security concerns
