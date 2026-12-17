# GitHub workflow and roadmap
Use GitHub Projects for status and priorities, Issues for acceptance criteria and tasks, PRs for review/history. Chronicle gets its own dedicated Project board when its repository is created. Public issues/PRs are sanitized; sensitive tasks are tracked privately. Do not put operational secrets or private identifiers in public tracking. Project fields suggested: status, priority, milestone, type; statuses Backlog/Ready/In progress/In review/Done/Blocked. The owner has GitHub Pro (Education); verify each feature on the actual repository before relying on it.

## Work cycle
Issue -> focused branch -> commits -> PR with linked issue, acceptance criteria, tests, documentation, risk/rollback -> CI -> owner review -> owner-approved merge. Suggested Conventional Commits and branch names feat/123-logging, fix/456-export; finalize conventions during setup. Create feature/bug/technical issue forms and PR template in setup. Protect main with a ruleset and require checks; avoid bypassing safeguards. Apply this full workflow to Chronicle; documentation-only or archival repositories use a lighter version. Agent explains significant concepts, alternatives and asks owner to perform selected learning tasks. No unsolicited scope.

## Manual releases
Semantic versioning; agent proposes version, prepares changelog/release notes and reminds owner when milestone is ready. Owner explicitly approves version bump/tag/publication and production deployment. CI automated, releases not. Verify deployment gating independently. Record test evidence and known issues. Example sequence (not committed dates or versions): v0.1 foundation, v0.2 logging, v0.3 collection, v0.4 insights/exports, v1 stable after complete scope and acceptance tests. Pre-production artifacts must not contain personal data.

## Sequence
2. Initialize public repo, MIT license, templates, board, CI baseline and rulebook.
3. Figma design and fictional browser prototype; owner approval gate.
4. Technical design, provider/free-tier/auth verification and schema decisions.
5. Implement logging and manual fallback, then collection and historical bulk/season flow.
6. Insights, context exports, backup/restore, PWA, themes and agreed layouts; test.
7. Owner usage/refinement, manual stable release. Additional themes and automated backups later.

Track actual completion only in GitHub; this is sequence, not progress. Learning notes are reusable sanitized material in the owner's private learning notes, not duplicated project status.
