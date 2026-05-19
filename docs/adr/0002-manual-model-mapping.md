# ADR 0002: Manual Model Mapping

## Status

Accepted

## Context

Code generators such as `freezed` and `json_serializable` are useful in large
apps, but a starter should be easy to clone, inspect, and run before teams add
their preferred generator stack.

## Decision

Use explicit model classes and manual `fromJson`/`toJson` mapping in the starter.

## Consequences

- No build runner is required for the baseline project.
- Mapping code remains visible for education and review.
- Teams can add generator-based DTOs later without changing the architecture.
