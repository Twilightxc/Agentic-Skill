**Trigger:** Load when designing or implementing backend services, APIs, or data-layer/persistence code — REST/GraphQL endpoints, database schemas, or service-to-service communication.

# Backend Architecture

Complements `skill_architect.md` (service *boundaries* and resiliency) and `skill_polyglot_coder.md` (per-language idioms) — this file owns the API/data-layer conventions between those two layers.

## API Design
- Resource-oriented naming; idempotency keys on POST/PUT that can be safely retried
- Explicit versioning strategy (URI or header) decided up front, not bolted on after the first breaking change
- Paginate any collection that can grow unbounded; never return "all rows" as the default
- Consistent error envelope (e.g., `problem+json`) across every endpoint — no endpoint-specific ad hoc error shapes
- Rate limit per client/device identity, not just per IP

## Data Layer
- Normalize by default; denormalize only with a stated, measured reason (read pattern, latency budget)
- Migrations are additive and reversible — no destructive schema change without a rollback path
- Multi-step writes wrapped in a transaction; partial writes are a bug, not an edge case
- Avoid N+1 queries — batch, join, or use a dataloader pattern instead of looping queries
- Size connection pools to measured concurrency, not a guessed round number

## Service Communication
- Synchronous (REST/gRPC) when the caller needs an immediate answer; apply `skill_architect.md`'s timeout/retry/fallback rules to every such call
- Asynchronous (message queue/event bus) to decouple producers from consumers or handle bursty load
- Consumers must be idempotent under at-least-once delivery; route unprocessable messages to a dead-letter queue instead of dropping or infinite-retrying them

## High Fan-In Ingestion (many producers, few backend instances)
- Prefer an async message broker over synchronous per-caller REST calls when producer count vastly exceeds backend instance count (e.g., device fleets, IoT telemetry)
- Time-series data belongs in a time-series-optimized store, not a general RDBMS table scanned by timestamp
