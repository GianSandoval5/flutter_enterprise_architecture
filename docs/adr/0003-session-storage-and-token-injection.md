# ADR 0003: Session Storage and Token Injection

## Status

Accepted

## Context

Authentication should not leak into every feature repository. REST modules need
authenticated requests without duplicating token lookup or header wiring.

## Decision

Persist session state through `SecureStorageService`, expose tokens through
`AuthTokenProvider`, and attach Bearer tokens through a Dio interceptor.

## Consequences

- Feature data sources stay focused on API contracts.
- Logout has a single storage clearing path.
- Tests can replace secure storage with an in-memory implementation.
