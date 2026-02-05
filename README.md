# Ledger-First Banking Core

An **experimental financial core** built around immutable transaction logs, double-entry accounting, idempotent operations, and audit-first design principles.

This project explores how modern banking and fintech cores are designed **from first principles**, prioritizing correctness, traceability, and long-term maintainability over convenience.

---

## Philosophy

This system is built on a few non-negotiable ideas:

- **The ledger is the source of truth**
- **All transactions are append-only**
- **Balances are derived, never stored**
- **Every transaction is double-entry**
- **Idempotency is enforced at the database level**
- **Auditability is a first-class concern**

If a state cannot be reconstructed from the ledger, it does not exist.

---

## What this is (and is not)

### This *is*

- A minimal banking / fintech **ledger core**
- A learning and experimentation ground for:
  - Accounting systems
  - Financial correctness
  - Event-like data models
- A portfolio-grade backend system
- A foundation that could later be rewritten in Rust

### This is *not*

- A full digital bank
- A payments UI
- A reporting or analytics engine
- A CRUD-first application

---

## Architecture Overview

The system is deliberately layered:

```text
app/             → API & application use cases (FastAPI)
ledger/          → Pure domain logic (framework-free)
infrastructure/  → Database & persistence
tests/           → Ledger invariants and correctness tests
