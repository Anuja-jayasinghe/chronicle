# Chronicle agent rulebook

Read this file, docs/INDEX.md, product/design/engineering/workflow documents, then inspect the actual repository, open issues and relevant PRs. If GitHub access is missing, disclose it; never invent status. Identify the current issue and acceptance criteria before editing. Reconcile conflicts with the owner; accepted decisions outrank agent suggestions. No production implementation before retirement gate and prototype approval.

## Product invariants
Personal collection, not discovery, streaming, social or task management. Only movies, series and games. Completion-first, one record per title; season-level TV history only. Month or unknown. Optional sentiment and hidden notes. Manual fallback; no rewatch/replay, session, watchlist or scheduled catalog sync. Private owner-only access enforced server-side. Preserve personal records independently of metadata. Zero recurring costs; no paid changes.

## Engineering and collaboration
- Explain significant tradeoffs and teach the owner; offer alternatives when meaningful. Owner is final decision maker. No autonomous merges, releases, tags, version bumps, production deployments or destructive operations.
- Work from an issue on a dedicated branch. Keep changes focused; PR links issue, explains what/why, verifies acceptance criteria and lists risks, tests and documentation. Never claim unrun tests passed.
- CI: lint, types, unit/integration/end-to-end checks as relevant, build. Isolate preview and test data from production. Never expose secrets in logs, public issues, commits or fixtures.
- Use existing design tokens; support keyboard, screen readers, reduced motion, readable contrast, mobile and desktop. Do not replace nostalgic identity with generic dashboards.
- Update canonical docs in the same PR when behavior or decisions change. Record rationale in decision history; avoid duplicated status files. Use GitHub board/issues/PRs for actual progress and blockers. Update issue/PR handoff with changed files, validation, remaining work and next steps.
- Suggest release version and notes at release-ready milestones; remind owner to approve/publish. CI may automate checks, not versioning or release authorization.
- Generalizable learning notes go to the owner's private learning notes after sanitization. Chronicle documents its own infrastructure in `docs/infrastructure/`, and every line of it must be public-safe (see docs/ENGINEERING.md: no account, project or team IDs, dashboard URLs, counts, billing details or screenshots). Private identifiers are not stored in Git. Never commit credentials, tokens, API keys, passwords or connection strings, even to a private repo. Never copy sensitive files into this repo.
