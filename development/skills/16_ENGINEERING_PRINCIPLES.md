# 16 — Engineering Principles

**Purpose:** Numbered, quotable engineering rules that govern every design, specification, and code change in `found-it-ecosystem`.

**Confidence note:** verified against `found-it-ecosystem/handoff.md`, `found-it-specs/development/git-guidelines.md`, and CSci 135 Module 2 guidelines on 2026-11-17.

## Principles

1. **Privacy is enforced at the ingestion boundary, not in the UI.**
   - *Reasoning:* If `found-it-api` stores raw GPS coordinates or linkable user trails and relies on `found-it-web` or `found-it-android` to hide them, any network inspector compromises user safety. Fuzz coordinates, strip EXIF data, and enforce `expires_at` before persistence.
   - *Evidence / Source:* CSci 135 Required Solution Layers (`09_SECURITY.md`).

2. **Verify repository boundaries before running multi-repo commands.**
   - *Reasoning:* `found-it-ecosystem/` is a multi-repo parent workspace, not a monorepo. Every git operation must explicitly target `found-it-specs`, `found-it-web`, `found-it-api`, or `found-it-android`.
   - *Evidence / Source:* Incident #1 (`06_FAILURE_STORIES.md`).

3. **Server `id` indexes rows; `*_uuid` connects the ecosystem.**
   - *Reasoning:* Sequential server IDs cannot be generated offline by `found-it-android` and leak record counts if exposed. Every foreign key across local and server databases must use `<entity>_uuid`.
   - *Evidence / Source:* CSci 135 Procedure 6 Database Schema rules (`07_DATABASE.md`).

4. **Practical and social utility beats financial bait.**
   - *Reasoning:* Offering monetary rewards, credits, or public karma points invites bounty scams, false claims, and spam sightings. Enforce community integrity via internal community-guideline hits instead of visible reputation scores.
   - *Evidence / Source:* CSci 135 Module 2 Design Guidelines (`01_ARCHITECTURE.md`, `09_SECURITY.md`).

5. **Keep the MVP lean enough to ship and verify end-to-end.**
   - *Reasoning:* Over-engineering with nice-to-have features delays time-to-market and multiplies cross-repo maintenance across Web, API, and Android. Every feature in `analysis/business-logic-v1.x.md` must directly serve reporting, discovering, confirming, or safely recovering local items/sightings.
   - *Evidence / Source:* CSci 135 Procedure 4.5 (`14_DEVELOPER_WORKFLOWS.md`).

6. **Trust the code over any document, including this one.**
   - *Reasoning:* Specifications and skills documents guide engineering, but when runtime behavior and documentation diverge, verify the actual repository state first and fix the stale document in the same change.
   - *Evidence / Source:* `handoff.md` core standard.
