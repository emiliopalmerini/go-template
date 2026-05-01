# ADR-0001: Record Architecture Decisions

- **Status**: Accepted
- **Date**: 2026-05-01
- **Deciders**: <names>

## Context

We need to track architectural and design decisions made on this project so future contributors can understand the *why* behind the code, not just the *what*.

## Decision

We will use Architecture Decision Records (ADRs), one Markdown file per decision, stored in `docs/adr/`.

Each ADR is numbered sequentially (`NNNN-kebab-case-title.md`) and follows `docs/adr/template.md`.

ADRs are **pre-registered**: written and approved *before* implementation. Tests encode the spec captured in the ADR.

## Consequences

### Positive
- Reasoning behind decisions is preserved next to the code.
- New contributors can read ADRs to ramp up.
- Pre-registration forces clarity before implementation.

### Negative
- Slight upfront overhead per non-trivial change.

## References

- Michael Nygard, [Documenting Architecture Decisions](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions)
