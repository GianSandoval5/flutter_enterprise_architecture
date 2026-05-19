# API Contracts

The starter centralizes HTTP access in `core/network/api_client.dart`.

## Current Example

`ProfileRemoteDataSourceImpl` calls:

```http
GET /users/1
```

Default development base URL:

```text
https://jsonplaceholder.typicode.com
```

Override it per environment:

```bash
flutter run --dart-define=ENV=dev --dart-define=API_BASE_URL=https://api.example.com
```

## Error Mapping

Dio exceptions are mapped to typed application exceptions in `ApiClient`:

- `UnauthorizedException` for `401` and `403`.
- `NetworkException` for timeouts and connection failures.
- `NetworkException` with status code for other failed HTTP responses.

Repositories convert exceptions into domain-friendly `Failure` values through
`Result<T>`.
