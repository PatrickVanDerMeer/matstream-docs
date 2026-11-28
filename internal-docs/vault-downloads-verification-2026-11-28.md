# Vault extension downloads — 2026-11-28

## Prepared downloads

- `MatStream-Vault-2025-Extensions.zip`: client extension, shared rules, source and installer. No 2025 Job Processor worker.
- `MatStream-Vault-2026-Extensions.zip`: client extension, publishing worker/host, rule-settings tool, shared rules, source and installer; targets Vault 2026.4+ and .NET 10.
- `MatStream-Vault-2027-Extensions.zip`: client extension, publishing worker/host, rule-settings tool, shared rules, source and installer.
- `MatStream-Vault-Extensions-Source.zip`: shared production code, required Connect code, build scripts and SDK-independent tests.
- Each ZIP has a SHA-256 companion. Binary packages also contain a per-file manifest, README and third-party NuGet notices. Private signing keys, credentials, database/configuration backups and Autodesk SDK/client DLLs are excluded by the packaging allowlist and checks.

The installed Vault Client/SDK 2026.4 build is **31.4.59.0**. The 2026 client extension and worker compile successfully against those actual dependencies, with API version 19 / assembly generation 31. The package is linked on the downloads page; the former pending status is removed.

## Completed 2026 verification

- Client and worker Release builds against the installed 2026 SDK/client: zero warnings/errors.
- **42 client checks**, including exact iteration selection, batch submission, 2026 provenance, native-job attribution, SDK generation, API version 19.0 and exact registration/interface identity.
- **38 worker checks**, including SDK generation, API version 19.0, exact registration/interface identity, all six handler interface methods, job dispatch, early rejection, sanitized errors, retry behavior and exact-file acquisition guards.
- Extracted the final 2026 ZIP into an isolated directory; rebuilt client, worker, publishing host and setup using only the included source, installed dependencies and a generated development signing key. No private MatStream signing key was present.
- Installer `-Component Worker -WhatIf` accepted the installed 2026.4 version, verified all payload hashes and selected the correct 2026 client/worker destinations without writing to them.
- All three downloadable binary packages were regenerated with the shared source snapshot and checksum companions. ZIP, manifest and served-download integrity checked; strict documentation build passed.

No new live Vault 2026 login, extension deployment, Inventor Server export or MatStream publishing run was performed. These are compiled/isolated SDK checks, not an end-to-end certification claim.

## Verification performed

- Release compilation: Client 2025 (.NET Framework 4.8), Client 2027 (.NET 10), Worker 2027, PublishingHost and PublishingSetup. No warnings/errors in the extension builds.
- Rebuilt extracted source in a separate directory, without the private MatStream signing key: Client 2025, Client 2027 and Worker 2027 plus host/settings. The build script generated its own development key.
- 39 isolated Client 2025 capture/selection checks.
- 33 isolated worker acquisition/dispatch checks against the installed 2027 SDK.
- 36 SDK-independent parameter/snapshot checks.
- 33 isolated durable account-attribution checks, including new 2026 native/manual/release-event provenance cases and rejection of an unrecognized future generation.
- Deliberately supplied 2027 dependencies to the 2026 client and worker builds. Both refused generation 32 instead of silently producing a mislabeled 2026 DLL.
- Installer `-WhatIf` verified Client 2025 and Client/Worker/Setup 2027 destinations without changing them.
- Corrupted a DLL in an extracted test package: installer rejected its hash before installation.
- Requested Worker from the 2025 package: installer explicitly refused the unavailable component.
- ZIP integrity tested on creation; per-file installer manifests checked during previews.
- Strict documentation build passed.

No installed extensions, live Vault settings, lifecycle states, jobs, Connect credentials, API connections or MatStream items were changed. No new live publish/load/export test is claimed for these download binaries.

## Runtime boundary

The 2026 .NET 10 package is for Vault 2026.4 or later. Earlier 2026 clients have an explicit .NET 8 source target; the current worker requires .NET 10. The .NET 10 worker also depends on the existing MeshOptimizer package targeting .NET 10, so changing only its target framework does not produce a supported .NET 8 worker.

The native 2025 worker is a separate compatibility task because that Job Processor runs .NET Framework 4.8. The user was asked whether the existing mixed setup (Client 2025 with Worker 2027) is sufficient for the 2025 download.

Runtime reference: [Autodesk — Compatibility of .NET Framework 4.8 plug-ins with Vault 2026](https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Compatibility-of-NET-Framework-4-8-plug-ins-with-Vault-2026.html).
