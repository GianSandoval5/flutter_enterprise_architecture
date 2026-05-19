# ADR 0001: Feature-First Clean Architecture

## Status

Accepted

## Context

Enterprise Flutter apps usually grow by product capability, not by technical
layer. A layer-first tree can make small apps look organized, but it becomes
harder to assign ownership and review changes as teams grow.

## Decision

Use feature-first modules. Each feature owns `data`, `domain`, and
`presentation` folders. Cross-cutting infrastructure stays in `core`.

## Consequences

- Feature ownership is clear.
- Domain code stays portable and testable.
- Data sources can evolve independently per feature.
- Shared abstractions must be promoted carefully into `core` or `shared`.
