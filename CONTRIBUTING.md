# Contributing to HambaHub

Thank you for contributing to HambaHub — the National Smart Livestock Market Platform for Bangladesh.

## Prerequisites

- Go 1.21+
- Rust 1.70+ (edge agent)
- Python 3.11+ (AI services)
- Node.js 18+ (Next.js dashboard)
- Flutter 3.16+ (mobile app)
- Docker & Docker Compose
- [Buf](https://buf.build/) for protobuf compilation

## Quick Start

```bash
git clone https://github.com/hambahub/platform.git
cd platform
cp .env.example .env
make up          # Start PostgreSQL, Redis, Kafka, ClickHouse, Qdrant, MinIO
make db-migrate  # Apply Flyway migrations
make proto-gen   # Generate Go and Python stubs from proto files
```

## Development Workflow

### Branching Strategy

- `main` — Production-ready. Protected. All merges require a PR, review, and passing CI.
- `develop` — Integration branch. Feature branches merge here first for pre-release testing.
- `feature/*` — New capabilities. Branched from `develop`, merged back after review.
- `release/*` — Release candidates. Created from `develop`, merged to `main` and back to `develop`.
- `hotfix/*` — Emergency production fixes. Created from `main`, merged to `main` and back to `develop`.

**No direct commits** to `main` or `develop`.

### Commit Message Format

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <subject>

<body>

<footer>
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`, `perf`, `ci`

Example: `feat(payment): add split-hasil calculation for mother-calf waiver`

### Pull Request Process

1. Create a feature branch from `develop`.
2. Write code following the conventions below.
3. Ensure all tests pass: `go test ./...`, `cargo test`, `pytest`.
4. Run `buf lint` and `buf generate` — zero errors.
5. Open a PR against `develop` using the PR template.
6. Request review from the CODEOWNERS team.
7. Squash merge after approval and CI passes.

## Coding Standards

### Go
- `golangci-lint` with zero errors.
- PascalCase for exports, camelCase for locals.
- `context.Context` as first parameter in all functions that do I/O.
- Error wrapping: `fmt.Errorf("context: %w", err)`.
- Money: `int64` poisha internally, BDT only for display.

### Rust
- `cargo clippy -D warnings` — zero warnings.
- Prefer `&str` over `String` for function parameters.
- `anyhow` for application errors, `thiserror` for library errors.
- `tracing` for structured logging.

### Python
- `black`, `isort`, `mypy` — all must pass.
- FastAPI with Pydantic models.
- Never load ML models at import time; use startup events.

### Flutter
- `flutter_lints` (strict mode).
- Riverpod for state management.
- Drift (SQLite) for local database.

### Next.js
- ESLint + Prettier.
- Functional components with TypeScript.
- SWR for data fetching with JWT interceptor.

## Testing

The testing pyramid: 60% unit, 30% integration, 10% E2E.

- **Unit:** `go test`, `cargo test`, `pytest`, `flutter test`, `jest`
- **Integration:** `testcontainers` for PostgreSQL/Redis/Kafka
- **E2E:** Playwright (web), Flutter `integration_test` (mobile)
- **Performance:** k6, Locust
- **Chaos:** Chaos Mesh

All tests must pass in CI before a PR can merge.

## Architecture Alignment

The Architecture document (`HambaHub_Architecture_v1.md`) is the single source of truth. If there is a discrepancy between code and the Architecture, the Architecture wins. Update the code, not the Architecture (unless you, the architect, explicitly approve the change via a separate PR).

## Database Migrations

- Migrations are sequential (`V001__`, `V002__`, ...).
- Managed by Flyway — never modify an applied migration.
- Review all DDL with the platform team before merging.
- Test migrations against a fresh database in CI.
