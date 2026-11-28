# Vault publishing — MatStream Connect user identity

## Implemented

- New Vault submissions capture the authenticated **MatStream Connect User login** ID/email over a local named pipe restricted to the same Windows user and desktop session. The response contains identity/timestamp only, never a password, bearer token, refresh token or API key. Missing, anonymous, API-key-only, malformed or stale identity fails capture; there is no Autodesk-account fallback.
- Manual jobs carry `MatStream.Release.UserId` and email with `.MatStreamConnect.ManualPublish` provenance. Native lifecycle capture uses schema 2 job-bound Vault attributes with `.MatStreamConnect.LifecycleAttribute` provenance. The existing actor/file/iteration/transition binding and write-once protections remain. Older schema 1 Autodesk-attributed jobs remain readable; new capture does not manufacture that identity.
- Worker metadata identifies `IdentityProvider=MatStreamConnect` and `MatStreamUserId`; new records omit `AutodeskId`. Local publishing context now uses `ExecutingUserEmail`. Hosted API contracts are unchanged: the worker still delegates through its workspace API key and the APIs enforce that user's normal permissions.
- One stable Connect executable supports simultaneous `--user` and `--worker` connections with separate singleton/IPC names, settings, encrypted credential storage, startup entries and tray labels. Headless Vault bundles route to the Worker connection only. The User connection exposes the identity pipe; the Worker connection cannot supply a user identity.
- Existing worker API-key files/settings remain in their original location. Interactive User settings/tokens migrate to the separate User profile without copying API-key credentials. Rerunning migration preserves existing User customizations. Legacy startup registration is retained for the corresponding role. Browser file actions route to User.
- Connect login/tray controls open the other connection. Vault's Release account status shows the Connect user and can open User login. Worker rule settings open Connect with `--worker`.
- Workflow, reference pages, source README, source ZIPs and all three versioned extension downloads updated. The Connect download was refreshed with the stable executable and complete assets, excluding saved settings/credentials.

## Verification

- **118 Connect tests** pass, including authenticated identity, missing/API-key identity rejection, logout, stale response, actual private-pipe roundtrip, role routing and migration/credential separation.
- **46 isolated capture checks per client version** pass for 2025, 2026 and 2027.
- **38 isolated worker checks per worker version** pass for 2026 and 2027.
- **46 attribution**, **36 parameter/snapshot** and **19 publishing-reliability** checks pass, including mixed-identity rejection and legacy job compatibility.
- Extracted source builds passed without the private MatStream signing key (2025 client and 2026 worker/host/setup).
- Live read-only identity probes succeeded through the client code for **all three SDK generations**, including the .NET Framework 4.8 client communicating with the modern Connect server. Each probe prepared an in-memory fake-file job containing the actual Connect identity and no Autodesk field; no Vault connection, release or job submission occurred.
- Actual User connection restored its saved local session. Starting the separate Worker connection did not replace or sign out User. Final status: User authenticated; Worker awaits API key. There was **no saved API key in the pre-update storage**, so none was recovered or invented.
- Versioned ZIP payload manifests/checksums and credential/SDK/signing-key exclusions verified. Strict documentation build passed.

## Local deployment

Installed the updated stable Connect, Client extensions 2025/2026/2027 and Worker/host/setup 2027 after the user confirmed applications were closed. Installed files were hash-verified. A hidden, windowless settings helper was closed to release the binaries. Backups are retained under the current user's `MatStream/DeploymentBackups` and the installer's `ProgramData/MatStream/VaultPublishing/installation-backups` directories. Existing connection settings were verified unchanged during binary replacement; saved User login was migrated and restored.

Job Processor remains stopped. No live publishing, Vault lifecycle configuration, item revisions, API keys, permissions or MatStream items were changed by this task. No hosted API deployment or SQL migration is required for this client/worker identity change.
