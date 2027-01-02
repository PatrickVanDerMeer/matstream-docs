# Document Control help

For Document Control work, read the current user workflow at
`docs/workflows/document-control/index.md` and the nonpublished test/handover plan at
`internal-docs/document-control-acceptance-run.md`.

For implementation decisions, read
`../MatStream.API/docs/category-purposes-and-workflows.md` in the matching API
checkout, or the current master API checkout if this is a documentation-only
worktree. Update help and test expectations when an agreed design changes.

User help must describe the actual interface in plain language. Keep implementation
details in single-paragraph `<!-- AI: ... -->` comments next to the relevant steps.
Keep test status honest: authoring/building a guide does not prove its browser
workflow has passed. Do not publish local workspace identities or test evidence.
