# Public-safe decision history
Baseline 2026-12-16, before implementation. Numbering here is local to Chronicle; cross-project register is private. Future decisions supersede rather than silently erase history. Record context, decision, alternatives, consequences, status and issue/PR reference.

| Decision | Rationale | Status |
|---|---|---|
| Personal owner-only journal, public MIT source | Focus on daily use; private personal history | Accepted |
| Movies, series, games only | Avoid premature abstraction | Accepted |
| Completion-first, one title record, season-level TV | Reduce administrative friction; no replay/session tracking | Accepted |
| Month or unknown, no day/year-only | Useful history without false precision | Accepted |
| Optional original four-level sentiment, hidden notes | Recommendation signal without reviews | Accepted |
| Universal search, manual fallback, bulk historical mode | Fast logging independent of provider | Accepted |
| Collection-first, no discovery/wishlist | Owner wants personal collection, not streaming homepage | Accepted |
| Scrapbook/Index/Shelf; independent light/dark/system themes | Personality and practical navigation | Accepted |
| Detailed insights and portable context exports | Core value without embedded AI | Accepted |
| On-demand metadata and manual refresh | Avoid catalog maintenance and cost | Accepted |
| External artwork with permitted cache and placeholders | Distinctive presentation without storage overhead | Accepted |
| Full manual backup/restore | Personal history must be portable and recoverable | Accepted |
| Shared identity if feasible, explicit owner authorization | Convenience without household-wide access | Conditional |
| Next.js modular monolith, Neon, Drizzle, Clerk, Vercel | Simpler than separate backend; verify free tiers | Baseline, verification pending |
| Zero recurring cost, online PWA, isolated previews | Personal scale and maintainability | Accepted |
| Figma plus disposable interactive prototype before production | Validate experience before infrastructure | Accepted |
| Issues/PRs/Projects, CI, manual releases, owner-led learning | Traceable engineering and portable agent context | Accepted |
| Self-contained project; public-safe infrastructure docs in this repository, no central infrastructure repository | Infrastructure docs stay next to the code they describe; identifiers stay in provider dashboards, never in Git; retired records go to the owner's private archive | Accepted 2026-12-16 |

See PRODUCT.md, DESIGN.md, ENGINEERING.md and WORKFLOW.md for normative details. No implementation or approvals of exact design assets yet.
