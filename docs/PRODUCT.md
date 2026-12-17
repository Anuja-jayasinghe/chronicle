# Product requirements

## Purpose
Personal experience archive, not a streaming or discovery homepage. The primary job is fast logging and the secondary jobs are revisiting, analysis and portable recommendation context. Personal-only deployment; public source. Future categories and users are not implementation requirements.

## V1 behavior
- Collection homepage with Movies, Series, Games, recently added first. Only logged items. Search and filters across collection; Scrapbook, Index and Virtual Shelf layouts (first two prioritized); saved layout and light/dark/system preferences.
- Universal provider search, optional category filter, manual fallback. Select title and save with sensible defaults; target ordinary logging under 10 seconds, to validate in prototype. Prevent duplicate titles using provider identity and manual disambiguation; allow edits/deletion with confirmation.
- Movie: watched; series: completed/caught up/dropped as relevant, selected watched seasons with month per season; game: completed/played/dropped and actual played platform. No individual episode, playtime or session tracking. Exact series status transition rules and bulk defaults to be designed.
- Month/year or unknown, current month default; no day/year-only entry. Store technical creation/update timestamps separately. One record per title; no rewatches/replays. Optional four-level sentiment (Disliked, Okay, Liked, Loved); optional plain note behind additional options, no reviews. No separate favorites system unless approved later.
- Bulk historical logging: search, select multiple, save, unknown month default. No file import except full backup restoration.
- Detail/edit view, accessible keyboard and touch interaction, readable mobile and desktop.
- Detailed insights: lifetime counts, categories, monthly/yearly activity, genres, directors, actors, developers, actual gaming platforms, sentiment distribution. Unknown dates contribute to lifetime statistics only; distinguish series counts and season completions. Multi-genre counts may overlap; do not imply runtime equals time spent. Explicit unknown/unrated groups.
- Filtered CSV/JSON/Markdown exports; smart context presets for recommendations and preference summaries. Include relevant complete exclusion list independently of filtered preferences; identify title/year/category, distinguish outcomes and unknown values; notes opt-in, preview before export. No embedded LLM.
- Full versioned JSON backup and manual restore including records, season history, metadata, preferences and notes. Distinct from filtered exports. Restore validates schema, previews impact and requires confirmation; implementation semantics pending.
- Authenticated owner-only app; online-only installable PWA; separate database and deployment; Home Hub quick link and shared login if feasible.

## Explicit exclusions
LEGO or other categories, public discovery, watchlists, game backlog, reviews, attachments, custom list/tag systems, public profiles, shareable links, external service sync, scheduled metadata refresh, offline synchronization, native apps, gamification, direct AI, registration for other users, paid infrastructure. Additional themes and automated encrypted backups are roadmap items. Annual recap, deeper Hub logging, new hobbies, self-hosting and hosted multi-user service are future candidates, not commitments.

## Acceptance targets (proposed, not measured)
Normal log <10s; manual entry <20s; find old record <10s; filtered export <15s. Test with actual owner on phone and laptop. Manual logging works during provider outages. No duplicate records, no unauthorized reads/writes, no personal data loss on validated backup round trip. All targets require verification.
