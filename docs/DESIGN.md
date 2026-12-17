# Design direction
A journal that grew up with its owner: childhood sticker books, teenage scrapbooks, handwritten captions, movie tickets, game cases, and mature organization. Not generic SaaS, streaming hero banners, fake clutter or gamification.

## Visual system (exploration, not approved tokens)
Warm notebook paper #F7EEDC, pencil ink #41372F, faded blue #8296AB, dusty rose #D3A49F, old sticker yellow #E5CB82, olive #A2AB8B. Explore Caveat, Kalam, Patrick Hand and Architects Daughter for headings/captions; functional text remains highly readable. Validate font licenses, contrast and actual mobile rendering. Light/dark/system use shared semantic tokens. More nostalgic themes later.

Original hand-drawn sentiment icons for Disliked, Okay, Liked, Loved; accessible labels and non-color-only selection. Original category placeholders and purposeful decorative assets. Preserve provider artwork in printed-photo/clipping/case frames, no need to transform every image. Avoid pervasive rotation, texture, tape and decorative animation.

## Layouts and prototype
Scrapbook (default): printed artwork and handwritten captions. Index: compact searchable list for large collections. Virtual Shelf: physical-media-inspired cases, responsive rather than desktop-only. Layout and theme independent. Design all three; prioritize Scrapbook/Index implementation, agree Shelf milestone with owner.

Figma visual identity/components and mobile/desktop screens, then disposable interactive browser prototype with fictional records. Prototype routes: collection, universal quick log, manual fallback, bulk log, series season update, edit, filters, layout/theme switching, insights, export preview, backup/restore confirmation, empty/loading/error states. No real auth, database or metadata connections until approval. Test actual phone/laptop, keyboard, contrast, legibility, reduced motion and large collection behavior. Document approved assets, tokens, component states, screenshots and design links in repo; no dependence on Figma access.

## Gate
Owner approves visual identity and core experience before production implementation. Record approval in an issue/PR. Prototype is disposable; reuse only if it meets production architecture and quality requirements.
