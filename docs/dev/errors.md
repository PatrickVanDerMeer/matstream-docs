# API errors and troubleshooting

Start with the HTTP status code. When a response contains a MatStream error envelope, inspect `error.message`, `error.code`, and `error.status`. Some authentication, validation, or infrastructure failures can return another format or an empty body, so do not assume every error has the same JSON shape.

| HTTP status | What to check |
| --- | --- |
| 400 | Required fields, JSON types, route IDs, and request validation details. |
| 401 | Client ID/secret, enabled status, expiry, token expiration, and the `Authorization: Bearer ...` header. |
| 403 | Required executing-user email, active Editor membership, workspace scope, and grants/entity permissions for the operation. |
| 404 | Endpoint spelling, workspace slug, resource ID, and the workspace API address returned by lookup. A workspace lookup can also return 404 when the workspace is unavailable to the user. |
| 429 | Request frequency. Honor `Retry-After` if present and reduce concurrent requests. |
| 500-599 | Service availability. Record the time and request details for support. |

## Authentication fails

Confirm that the key is enabled and has not expired or been revoked. Connection validation uses the client ID, secret and workspace slug. Token exchange additionally requires `executingUserEmail`; it does not use a bound-account email. Never send the client secret as the bearer token.

## Authentication works but workspace requests fail

Resolve the workspace again and use the returned `workspaceId` and `tenantApiBaseUrl`. Check that the executing user can access the key’s workspace and perform the requested action. A successful credential-only connection check does not grant tenant access; obtain a token with the executing email before reading or writing workspace data.

## Handle responses

Successful responses generally use an envelope with `ok: true` and a `data` value. Application errors can use `ok: false` and an `error` object. Check both the HTTP status and the response body.

Only retry writes when you know the operation can safely be repeated. A connection failure does not prove that the server failed to apply a change.

## Contact support

Include the request method, endpoint path, HTTP status, time of failure, and a trace ID if returned. Remove authorization headers, tokens, client secrets, and sensitive request data before sharing logs.
