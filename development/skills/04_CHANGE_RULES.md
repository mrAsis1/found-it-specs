# 04 — Change Rules

**Purpose:** Identify every cross-file and cross-repository lockstep set in `found-it-ecosystem` so changes never leave one repository or document out of sync.

**Confidence note:** verified against `found-it-ecosystem/AGENTS.md` and `found-it-specs@42f8851` on 2026-11-17. The code wins (see 16).

## Lockstep Sets

### Lockstep Set #1 — Agent Instructions & Workspace Discovery
1. `found-it-ecosystem/AGENTS.md`
2. `found-it-specs/AGENTS.md`
3. `found-it-web/AGENTS.md`
4. `found-it-api/AGENTS.md`
5. `found-it-android/AGENTS.md`
- **When to update together:** Whenever repository responsibilities, core tech stack, or top-level instruction paths change.
- **Miss →** AI agents or developers operating inside a single repository miss ecosystem-wide rules (`development/git-guidelines.md`, `development/skills/*.md`).

### Lockstep Set #2 — Business Logic to Schema & Client Access Matrix
1. `found-it-specs/analysis/business-logic-v1.x.md` (User Levels `A`–`E`, System Requirements, MVP Features and Access table)
2. `found-it-specs/design/db-schema/v1.x.y.sql` (Role enums, table columns, retention/TTL fields, moderation counters)
3. `found-it-api/` route authorization middleware (Role checks for `A` System Admin, `B` Admin, `C` Moderator, `D` Contributor, `E` Guest)
4. `found-it-web/` & `found-it-android/` role-gated UI routes
- **When to update together:** Whenever a user level, MVP feature access rule, or privacy constraint changes.
- **Miss →** Privilege escalation (e.g., `Guest` mutating data or `Contributor` accessing `Moderator` strike queues) or missing columns in Supabase.

### Lockstep Set #3 — Entity Identity & Foreign Keys (`*_uuid`)
1. `found-it-specs/design/db-schema/v1.x.y.sql` (PostgreSQL table definitions)
2. `found-it-api/` DTOs and Supabase query builders
3. `found-it-android/` local Room/SQLite entity schemas
4. `found-it-web/` TypeScript interfaces
- **When to update together:** Whenever adding or altering a table relationship.
- **Miss →** If any layer references server-only `id` instead of `<entity>_uuid`, Android local-to-server synchronization corrupts foreign key references.

### Lockstep Set #4 — Weekly Release Tags & Git Guidelines Table
1. Annotated Git tag on the target repository (`WFI.01.0.00Z`, `BFI.01.0.00Z`, `AFI.01.0.00Z`, `SFI.01.0.00Z`)
2. Release Tags table in `found-it-specs/development/git-guidelines.md` (Part 2 — Release Tags)
- **When to update together:** Every Friday ≥ 5:00 PM local time (or retroactive weekly cut) when a weekly release tag is created for any repo that had commits in that ISO week.
- **Miss →** `development/git-guidelines.md` release ledger drifts from actual `git tag -l` history.

## High-Risk Areas

- **Privacy & Location Fuzzing Logic:** Any change to coordinate rounding/grid snapping or post expiration (`expires_at`) must be verified against Required Solution Layers in `analysis/business-logic-v1.x.md` (see 09).
- **Schema Version Numbering:** Adding/altering tables in code increments patch (`v1.0.0` → `v1.0.1`), whereas exporting a full SQL snapshot from Supabase increments minor (`v1.0.0` → `v1.1.0`). Mixing these up breaks migration ordering.

## What to Retest After Cross-Repo Changes

1. Run `git status` across all 4 repositories (`found-it-specs`, `found-it-web`, `found-it-api`, `found-it-android`) to confirm no orphaned edits remain.
2. Verify every commit subject line is ≤ 50 characters and uses a valid `found-it-*` scope (`git log -n 5 --oneline`).
3. Verify `found-it-specs/development/skills/00_INDEX.md` confidence dates are updated if architecture or workflow rules changed.
