# Security

This starter treats authentication as infrastructure, not UI state.

## Session Storage

- Access tokens are stored through `SecureStorageService`.
- The default implementation uses `flutter_secure_storage`.
- Tests inject `InMemorySecureStorageService` to avoid plugin-bound test setup.
- `AuthLocalDataSource` owns session serialization and clearing.

## Request Authorization

`AuthInterceptor` reads the access token through `AuthTokenProvider` and attaches
it to outgoing Dio requests:

```http
Authorization: Bearer <token>
```

Feature repositories do not manually attach tokens.

## Logout

Logout clears:

- persisted access token
- cached user session
- in-memory auth state

The router then redirects protected routes back to `/login`.

## Production Notes

For a real backend, add:

- refresh token rotation
- short-lived access tokens
- certificate pinning when the product requires it
- server-driven session revocation
- audit logging for auth-sensitive actions
