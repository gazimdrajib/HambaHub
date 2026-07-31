# HambaHub

**National Smart Livestock Market Platform — Bangladesh**

HambaHub is the national operating system for Bangladesh's livestock market network — a polyglot, offline-first, AI-augmented platform that integrates physical hardware, edge computing, cloud services, financial engines, multi-species animal lifecycle management, real-time analytics, and LLM-driven intelligence into a single, ACID-compliant, event-sourced system.

## Overview

The platform replaces manual, paper-based, extortion-riddled processes that have governed Bangladesh's livestock markets for centuries. It is designed for the extreme conditions of rural Bangladesh: unreliable electricity, intermittent internet connectivity, dust, mud, and monsoon rain. Every market operates autonomously on a rugged edge server that can run for 8+ hours on battery backup with zero cloud connectivity.

### Key Capabilities

- **Offline-First:** Every market operates autonomously on its edge server. Cloud augments; never a dependency for real-time operations.
- **ACID Everywhere:** Every monetary transaction is atomic, consistent, isolated, and durable. Double-entry accounting balances at all times.
- **Immutable Audit Trail:** Every state change is recorded in append-only tables with cryptographic hash chaining.
- **Multi-Species Native:** Cattle, goats, sheep, and buffalo with species-specific hasil rules.
- **Modular Hardware:** Four deployment tiers (Basic → Enhanced → Full Smart Market → Enterprise) with incremental upgrade paths.
- **LLM-First Intelligence:** AI embedded as a first-class consumer and producer of events.

## Quick Start

### Prerequisites

- Docker & Docker Compose
- [Buf](https://buf.build/) CLI
- Go 1.21+ (for service development)
- Rust 1.70+ (for edge agent)
- Python 3.11+ (for AI services)
- Node.js 18+ (for web dashboard)
- Flutter 3.16+ (for mobile app)

### Setup

```bash
git clone https://github.com/hambahub/platform.git
cd platform
cp .env.example .env
make up          # Start PostgreSQL, Redis, Kafka, ClickHouse, Qdrant, MinIO
make db-migrate  # Apply initial schema (V001)
make proto-gen   # Generate Go and Python gRPC stubs
```

Verify infrastructure is running:

```bash
docker-compose ps    # All services should show "healthy"
```

## Monorepo Structure

```
hambahub/
├── .github/workflows/       # CI/CD pipeline definitions
├── proto/                   # Shared Protocol Buffers (gRPC)
├── sql/migrations/          # Database migration files (Flyway)
├── services/                # Backend microservices (Go, Rust)
├── ai-services/             # AI/ML FastAPI services (Python)
├── web/                     # Next.js admin dashboard & e-commerce
├── mobile/                  # Flutter mobile app
├── infra/                   # Terraform, Helm, Ansible, monitoring
├── tests/                   # Integration, E2E, performance, chaos tests
├── docs/                    # Architecture, playbooks, runbooks, training
├── ops/                     # Operational scripts, certificates, backups
├── common/                  # Shared Go libraries (crypto, KMS, logging)
├── docker-compose.yml       # Local development infrastructure
├── buf.yaml                 # Protobuf linting config
├── buf.gen.yaml             # Protobuf code generation config
└── Makefile                 # Common developer commands
```

## Documentation

- [Architecture v1.0](docs/architecture/HambaHub_Architecture_v1.md) — Single source of truth (living document)
- [Implementation Playbook v1.0](docs/playbooks/HambaHub_Implementation_Playbook_v1.md) — 14-phase build guide
- [AI Co-Engineering Roadmap](docs/playbooks/HambaHub_AI_Co_Engineering_Expanded_Roadmap.md) — AI-assisted development methodology
- [API Reference](docs/api/) — OpenAPI 3.0 specs and gRPC contract documentation

## Technology Stack

| Layer | Technology |
|-------|-----------|
| Edge (L1) | Rust (Tokio), RocksDB, Eclipse Mosquitto (MQTT) |
| Cloud Ingestion (L2) | Apache Kafka (Avro), PostgreSQL 15 + TimescaleDB + PostGIS, ClickHouse, MinIO/S3 |
| Core Services (L3) | Go (gRPC), Python (FastAPI), Redis |
| Intelligence (L4) | Python (FastAPI, vLLM, PyTorch), Qdrant, ClickHouse |
| Presentation (L5) | Flutter, Next.js, MapLibre GL, Kong |
| Infrastructure | Terraform, Helm, ArgoCD, Ansible |

## License

Proprietary. © HambaHub. All rights reserved.
