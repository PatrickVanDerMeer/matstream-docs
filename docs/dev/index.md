# MatStream API

Use the API to connect an ERP system, automate a workflow, or read MatStream data from your own software.

## How connections work

1. Obtain a workspace-scoped client ID and secret from your workspace administrator.
2. Supply the real executing user’s email with those credentials to `https://core.matstream.com/api/auth/api-token`.
3. Resolve your workspace by its slug to obtain its workspace ID and API base address.
4. Send workspace requests to the returned address with your access token.

The workspace slug is the name used in the application's `/w/<slug>` address. The numeric workspace ID is returned by the API; do not substitute the slug where a numeric ID is required.

!!! note "Workspace addresses"
    Authentication and workspace lookup use `core.matstream.com`. Workspace data requests use the `tenantApiBaseUrl` returned by workspace lookup. Do not assume these are the same address.

## Start here

- [Authentication](authentication.md)
- [First API request](first-request.md)
- [Errors and troubleshooting](errors.md)
- [Managing API keys](../admin/api-keys.md)

## Permissions

An integration acts as the explicitly supplied executing user, who must have active Editor membership and the permissions needed for each operation. The API key adds no administrator permissions and is restricted to its own workspace. Free-plan Editors are supported. Connection setup can validate a key without a user through `/api/auth/api-key/connection`; this returns workspace routing only, not a bearer token.

## Endpoint reference

The guides here describe authentication, workspace lookup, and an entity search example. They are not a complete endpoint catalog.

For request and response schemas, open `/swagger/index.html` on the API deployment you are connecting to, where enabled. The Core API describes authentication and workspace lookup; the workspace API describes operations on workspace data. Only use endpoints intended for external integrations; internal service authentication is outside the scope of this guide.
