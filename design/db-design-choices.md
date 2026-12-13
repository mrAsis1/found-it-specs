# Database Design Choices

Core database design conventions and architectural rules for **found-it (`FI`)** on **Supabase PostgreSQL** and local Android client storage.

## 1. Dual-Key Identity Strategy (`id` vs `*_uuid`)

Every entity table in the ecosystem separates physical server indexing from logical cross-platform relationships:

- **Server-Only Indexing Key (`id`):**
  - Defined as `BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY` on Supabase PostgreSQL tables.
  - Used strictly for internal physical clustering, B-tree index locality, and database administration.
  - **Never** used as a foreign key in any table, and **never** relied upon by `found-it-web` or `found-it-android` for record synchronization.
- **Canonical Cross-Platform Entity Key (`<entity>_uuid`):**
  - Defined as `UUID NOT NULL UNIQUE DEFAULT gen_random_uuid()`.
  - Used across both local client databases (`found-it-android` SQLite/Room) and the server database (`Supabase PostgreSQL`).
  - **All foreign keys across the entire schema must reference `*_uuid`** (e.g., `user_uuid`, `post_uuid`, `category_uuid`, `zone_uuid`, `claim_uuid`, `flag_uuid`).
  - **Why:** Enables offline-first UUID generation on mobile clients, prevents primary-key collisions during synchronization, and stops sequential ID enumeration attacks.

## 2. Schema Versioning & Migration Behavior

All SQL schema scripts reside in `found-it-specs/design/db-schema/` and follow a strict semantic versioning rule (`vMAJOR.MINOR.PATCH.sql`) distinguishing iterative migrations from full database exports:

- **Initial MVP Baseline (`v1.0.0.sql`):**
  - The complete, idempotent MVP database schema supporting all user levels (`A`–`E`), core tables, triggers, views, and privacy layers defined in `analysis/business-logic-v1.1.md`.
- **Forward Migrations (`v1.0.0` $\rightarrow$ `v1.0.1` $\rightarrow$ `v1.0.2` ...):**
  - Bump the **PATCH** version (`00Z`) whenever a developer or AI agent adds or alters tables, columns, indexes, triggers, or policies in code.
- **Full SQL Snapshots (`v1.0.0` $\rightarrow$ `v1.1.0` $\rightarrow$ `v1.2.0` ...):**
  - Bump the **MINOR** version (`Y` in `v1.Y.0`) whenever a developer exports a full SQL schema snapshot from Supabase to local repository storage (resetting the patch digit to `0`).
- **Breaking Major Revisions (`v1.x.y` $\rightarrow$ `v2.0.0`):**
  - Bump the **MAJOR** version only when a new major cycle of breaking business requirements is formally approved.

## 3. Idempotency Requirement

Every `.sql` file in `found-it-specs/design/db-schema/` must be **100% idempotent** so it can be executed repeatedly against a local or hosted Supabase PostgreSQL instance without failing:

- Use `CREATE EXTENSION IF NOT EXISTS ...`
- Wrap `CREATE TYPE` statements inside `DO $$ BEGIN ... EXCEPTION WHEN duplicate_object THEN NULL; END $$;` blocks.
- Use `CREATE TABLE IF NOT EXISTS ...` and `CREATE INDEX IF NOT EXISTS ...`
- Use `CREATE OR REPLACE FUNCTION ...` and `CREATE OR REPLACE VIEW ...`
- Precede `CREATE TRIGGER` with `DROP TRIGGER IF EXISTS ...`
- Use `INSERT INTO ... ON CONFLICT (...) DO NOTHING` for baseline seed records.

## 4. Privacy, Safety & Regulatory Compliance by Design

To enforce the **Required Solution Layers** in `analysis/business-logic-v1.1.md` at the database layer:

1. **Location Protection (Coordinate Fuzzing & EXIF Stripping):**
   - `item_posts` stores only fuzzed coordinates (`fuzzed_lat`, `fuzzed_lng` rounded to approximate ~110m–250m zones via database trigger) linked to a `campus_zones(zone_uuid)` record, plus an `exif_stripped = TRUE` check constraint. Raw high-precision GPS coordinates are never persisted.
2. **Retention Limits (Mandatory TTL):**
   - Every post and confirmation carries a mandatory `expires_at TIMESTAMPTZ NOT NULL` column (defaulting to 24 hours for `SIGHTING` posts and 14 days for `LOST` / `FOUND` posts, clamped to a 30-day maximum).
3. **No Per-User Location Trails:**
   - No continuous user-location history table exists.
   - `item_posts.reporter_uuid` is nullable (`ON DELETE SET NULL`) and automatically detached (`SET reporter_uuid = NULL, anonymized_at = now()`) once a post expires or resolves past its active retention window, making it impossible to reconstruct a user's historical movement trail.
4. **Aggregation Thresholds ($k \ge 5$):**
   - Administrative analytics query `vw_k_anonymous_zone_analytics`, which enforces `HAVING COUNT(DISTINCT post_uuid) >= 5` so sparse zones or time buckets cannot re-identify contributors.
5. **Explicit Data-Resale Consent (RA 10173 DPA Compliance):**
   - `users.data_resale_consent` defaults strictly to `FALSE` with an auditable `consent_updated_at` timestamp.
6. **Strike-Based Moderation (Zero Financial Bait or Visible Karma):**
   - The schema omits all wallet, bounty, credit, or public karma/reputation columns.
   - Moderation operates via `moderation_flags` and internal `users.guideline_strikes`: 3 distinct flags auto-quarantine a post (`post_status = 'QUARANTINED'`), and 3 confirmed Moderator hits auto-restrict posting privileges (`is_posting_restricted = TRUE`).
