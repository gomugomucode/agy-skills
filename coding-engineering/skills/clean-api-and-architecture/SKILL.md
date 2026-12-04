---
name: clean-api-and-architecture
description: Use when designing or refactoring backend services, REST/RPC endpoints, data models, or multi-module application code to enforce clear boundaries, boundary validation, safe database queries, and explicit error contracts.
---

# Clean API & Application Architecture

Keep systems easy to change by separating transport, domain logic, and persistence, while validating untrusted inputs and enforcing invariants at boundaries.

## 1. Layer Boundaries

- **Transport layer (routes/controllers/CLI):** Parse and validate inputs, enforce authentication/authorization, call a domain/service function, and map results to status codes or response schemas. Keep business rules out of HTTP handlers.
- **Domain/service layer:** Own business invariants, state transitions, and orchestration. Keep functions small, cohesive, and testable without spinning up an HTTP server.
- **Persistence/integration layer:** Encapsulate SQL/ORM queries and external API clients behind narrow interfaces returning typed domain records rather than leaking raw ORM models everywhere.

## 2. Boundary Validation & Contracts

- **Validate at the edge:** Parse every external payload (request body, query params, webhooks, env config, LLM tool args) with a strict schema (e.g., Pydantic, Zod) before passing data inward.
- **Explicit error semantics:** Distinguish validation errors (`400`/`422`), auth errors (`401`/`403`), missing resources (`404`), conflicts (`409`), and unexpected internal failures (`500`). Never catch broad exceptions and return `200 OK` or silently drop failures.
- **Bounded lists & pagination:** Every collection endpoint or batch query must enforce explicit `limit` / cursor pagination and safe maximum bounds.
- **Idempotency for mutations:** Protect payment, webhook, email, and background-job triggers with idempotency keys or atomic database constraints (`INSERT ... ON CONFLICT`) so retries do not duplicate side effects.

## 3. Data & Query Safety

- **Eliminate N+1 queries:** Fetch related records via joins, `IN (...)` batches, or explicit data loaders rather than querying inside loops.
- **Transactions for multi-step writes:** Wrap coupled state mutations in a single database transaction and keep slow external HTTP calls outside the open DB transaction when possible.
- **No secret or PII leaks:** Never log raw tokens, passwords, auth headers, or full user payloads in error messages or telemetry.

## 4. Simplicity & Maintainability

- **Wait for the third repetition:** Extract a shared helper when two blocks genuinely share invariant logic, but avoid speculative plugin registries, deep inheritance trees, or generic factories for single-use code.
- **Guard clauses & shallow nesting:** Validate preconditions and return early instead of nesting `if/else` blocks three or four levels deep.

## 5. Verification

- Test happy path, invalid input (`400`/`422`), unauthorized access (`401`/`403`), missing ID (`404`), and duplicate/retry behavior.
- Confirm query counts on list endpoints stay constant regardless of row count (no N+1).
