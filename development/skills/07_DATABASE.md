# 07 — Database

**Purpose:** Define the Supabase PostgreSQL identity strategy (`id` vs `*_uuid`), schema versioning rules, privacy retention invariants, and migration conventions for `found-it`.

**Confidence note:** verified against CSci 135 Module 2 specification and `found-it-specs@42f8851` on 2026-11-17 (pre-Procedure 6 schema generation). The code wins (see 16).

## Identity Strategy (`id` vs `*_uuid`)

Every core entity table in Supabase PostgreSQL **must** maintain two distinct identifiers:

| Column | Type | Scope | Purpose |
|---|---|---|---|
| `id` | `BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY` | **Server-only** | Internal B-tree indexing and physical row ordering inside Supabase PostgreSQL. **Never** used as a foreign key or exposed as a client sync key. |
| `<entity>_uuid` | `UUID NOT NULL UNIQUE DEFAULT gen_random_uuid()` | **Local + Server** | Canonical identifier across `found-it-android` (local DB), `found-it-api`, `found-it-web`, and Supabase PostgreSQL. **All foreign keys must reference `*_uuid`.** |

- **Why:** `found-it-android` and `found-it-web` create or cache records offline/client-side before server round-trips. Using `*_uuid` as foreign keys allows relational integrity across local and server databases without sequence collisions.
- **Miss →** Referencing `id` in a foreign key breaks offline client sync and violates Procedure 6 requirements.

## Constraints & Privacy Invariants

1. **Idempotent Schema Definitions:** Every SQL script in `found-it-specs/design/db-schema/` must be idempotent (`CREATE TABLE IF NOT EXISTS`, `CREATE INDEX IF NOT EXISTS`, `DO $$ BEGIN ... EXCEPTION WHEN duplicate_object THEN NULL; END $$;`) so it can be re-run safely on Supabase.
2. **Location Protection (Fuzzed Coordinates Only):** Tables storing item sightings or lost/found pins must store fuzzed/approximate coordinates (`fuzzed_lat`, `fuzzed_lng`, `location_label` or grid cell) and never store continuous per-user GPS history tables. *Miss → Creates a per-user location trail violating Required Solution Layers.*
3. **Retention Limits (TTL):** All sighting and lost/found post tables must include `created_at TIMESTAMPTZ NOT NULL DEFAULT now()` and `expires_at TIMESTAMPTZ NOT NULL` so expired records are automatically excluded from active feeds and purged/archived past retention windows.
4. **Strike-Based Moderation (No Public Karma):** User and post moderation uses internal community-guideline hit counters (e.g., `guideline_strikes INT NOT NULL DEFAULT 0`, `moderation_status`), never public reputation/karma points or financial reward columns.
5. **Explicit Data-Resale Consent:** User profile/consent records must store explicit opt-in consent (`data_resale_consent BOOLEAN NOT NULL DEFAULT FALSE`, `consent_updated_at TIMESTAMPTZ`), defaulting strictly to `FALSE`.

## Schema Versioning & Migration Strategy (`found-it-specs/design/db-schema/`)

| Change Type | Version Bump | Example | When Used |
|---|---|---|---|
| Initial MVP Schema | `v1.0.0.sql` | `design/db-schema/v1.0.0.sql` | First complete idempotent MVP schema (Procedure 6) |
| Forward Migration | Patch (`v1.0.0` → `v1.0.1` → `v1.0.2`) | `design/db-schema/v1.0.1.sql` | Developer or AI agent adds or alters tables/columns |
| Full SQL Snapshot | Minor (`v1.0.0` → `v1.1.0` → `v1.2.0`) | `design/db-schema/v1.1.0.sql` | Developer exports full schema snapshot from Supabase to local |

## Dangerous Operations

- **Never run `DROP TABLE ... CASCADE` or `TRUNCATE` on shared Supabase environments** without explicit team approval and a verified snapshot backup.
- **Never add a foreign key pointing to `<table>(id)`.** Always point to `<table>(<entity>_uuid)`.
