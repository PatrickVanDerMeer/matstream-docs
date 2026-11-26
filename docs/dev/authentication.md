# API authentication

Workspace API keys authenticate an integration. Workspace-data access requires a separate, explicit executing user whose permissions MatStream checks.

## Credentials and scope

Obtain the **Client ID**, **Client secret**, and workspace slug from your workspace administrator. No bound-account email is needed. For a data operation, also supply the real executing MatStream user's email. The account must be active, verified and an active Editor in the key's workspace, with the normal grants and entity/lifecycle permissions required by the operation. Free-plan Editors are supported.

Use the **Core API** for authentication (`https://core.matstream.com` on the hosted service). Use the returned tenant address for workspace data. For local testing, use your local Core address, such as `https://localhost:7273`, consistently for both authentication calls.

Keep secrets in a protected secret store. Run key-based integrations on trusted computers or servers; do not embed a secret in a public browser application. See [Managing API keys](../admin/api-keys.md).

## Validate a connection without a user session

Connection setup can check credentials and obtain routing for the key's own workspace:

```http
POST https://core.matstream.com/api/auth/api-key/connection
Content-Type: application/json
```

```json
{
  "clientId": "YOUR_CLIENT_ID",
  "clientSecret": "YOUR_CLIENT_SECRET",
  "workspaceSlug": "YOUR_WORKSPACE_SLUG"
}
```

A successful envelope contains `ok: true` and `data.workspaceId`, `data.slug`, `data.name` and `data.tenantApiBaseUrl`. This response contains **no bearer token** and gives no access to entities or files. A mismatched workspace, inactive workspace, invalid secret, or disabled/expired key is rejected.

This is the connection check used by MatStreamConnect's **API key login** tab. It requires no email.

## Request a token for an executing user

For each publication or workspace-data operation, exchange credentials with the initiating person's identity:

```http
POST https://core.matstream.com/api/auth/api-token
Content-Type: application/json
```

```json
{
  "clientId": "YOUR_CLIENT_ID",
  "clientSecret": "YOUR_CLIENT_SECRET",
  "executingUserEmail": "engineer@example.com"
}
```

Missing or unauthorized executing users receive no token. There is no integration-account fallback. Core signs the executing user's identity together with the key's workspace scope. The creator's permissions are not added.

Read `data.token` and `data.expiration` from the successful response, then send:

```http
Authorization: Bearer YOUR_ACCESS_TOKEN
```

Tokens are currently issued for one hour; use the returned expiration rather than assuming a fixed lifetime. API-key tokens have no refresh token. Exchange the same key and executing identity again when needed. Never replace the captured job identity with a different default user during retry or renewal.

The tenant API checks the signed workspace scope and revalidates the key and executing user with Core on each request. Normal endpoint grants, entity/category permissions and lifecycle rules still apply. Key tokens cannot manage accounts or API keys. Revoking a key prevents further authorized workspace requests, including requests with an earlier token.

## Connect and Vault identity

Vault Client captures the releasing person's Autodesk email with the job. Job Processor passes that captured email to Connect, which requests a separate in-memory publishing token. The API key is remembered locally; the executing user is supplied separately for each job. A job without the required identity fails before publishing.

Continue with [Your first API request](first-request.md) for a read-only example.
