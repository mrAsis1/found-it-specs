# 01 — Architecture

**Purpose:** Understand the `found-it` (`FI`) ecosystem topology, component ownership, end-to-end data flows, hard boundaries, and architectural decision records. Read this first.

**Confidence note:** verified against `found-it-specs@42f8851`, `found-it-api@42f8851`, `found-it-web@0911b43`, `found-it-android@5a8596c` on 2026-11-17 (Planning & Requirements Phase). The code wins (see 16).

## One-Paragraph Model

**found-it (`FI`)**, built by **404 Not Found**, is a community-powered, location-pinned, time-limited lost-and-found and hyperlocal item sighting platform for campus and local communities. Users report lost items, found items, or time-sensitive local sightings via the Web (`found-it-web`) or Android (`found-it-android`) clients. Neither client talks directly to the database for privileged mutations; instead, all client traffic routes through the backend service (`found-it-api`), which enforces privacy layers (coordinate fuzzing, retention TTLs, aggregation thresholds, no per-user location trails, and strike-based moderation) before reading or writing to the Supabase PostgreSQL database. All cross-cutting requirements, schemas, and governance live in `found-it-specs`.

## Components and Ownership

| Component (Repository) | Tag Prefix | Owns | Must Never Own |
|---|---|---|---|
| `found-it-specs` | `SFI` | Business logic (`analysis/business-logic-v1.x.md`), database schemas (`design/db-schema/v1.x.y.sql`), git guidelines, environmental scanning (`planning/`), and engineering skills (`development/skills/`). | Executable application runtime code or secrets. |
| `found-it-web` | `WFI` | React + TypeScript front-end web application, regulatory compliance views (Data Privacy Act disclosures, consent management, terms), and web user flows. | Direct Supabase service-role credentials or unmediated database mutations. |
| `found-it-api` | `BFI` | Backend web API mediating between `found-it-web` / `found-it-android` and the Supabase database API; enforces auth verification, coordinate fuzzing, TTL expiration, and moderation hits. | UI presentation logic or unvalidated pass-through SQL. |
| `found-it-android` | `AFI` | Android mobile client for field reporting, camera capture, and hyperlocal sighting discovery, with local SQLite/Room offline caching synced via `*_uuid`. | Direct database credentials or raw unfuzzed GPS persistence of other users. |

## End-to-End Data Flows

1. **Authentication:** User signs in via Google Sign-In on `found-it-web` or `found-it-android` → token is validated by `found-it-api` against Supabase Auth → user profile and role (`System Administrator`, `Administrator`, `Moderator`, `Contributor`, or unauthenticated `Guest`) are resolved.
2. **Sighting / Lost-and-Found Post Creation:** Authenticated `Contributor` submits an item report or sighting with location and optional photo → `found-it-api` strips EXIF metadata, snaps/fuzzes coordinates to an approximate zone (never storing exact private residential pins or per-user movement history), assigns an expiration timestamp (`expires_at`), and persists to Supabase PostgreSQL using `*_uuid` foreign keys.
3. **Discovery & Confirmation:** Users query nearby active posts → `found-it-api` filters out expired posts (`expires_at <= now()`) and posts hidden by community-guideline hits, returning only fuzzed coordinates and practical item details.
4. **Moderation Enforcement:** Community flags or moderator reviews apply community-guideline hits (`strike_count`) via `found-it-api` → posts or accounts exceeding thresholds are restricted without displaying public karma or reputation scores.

## Hard Boundaries

- **No Direct Client-to-DB Bypass (`found-it-web`, `found-it-android`):** Clients must communicate through `found-it-api` (`*-api/AGENTS.md`). *Miss → Privacy filters (location fuzzing, aggregation thresholds, hidden strike counts) can be bypassed by inspecting client network traffic.*
- **No Monetary, Credit, or Convertible Rewards:** Payoffs are strictly practical (recovering lost belongings, finding local availability) and social. *Miss → Violates core CSci 135 design guideline ("financial bait makes apps fail").*
- **No Per-User Location Trails:** Posts store a fuzzed pin for the item/sighting itself, decoupled from sequential user movement history. *Miss → Creates a stalking/surveillance surface violating Required Solution Layers.*
- **Dual-Key Database Identity (`id` vs `*_uuid`):** Server tables use `id` for internal indexing only; all foreign keys across local (Android) and server (Supabase) databases must reference `*_uuid`. *Miss → Offline-to-online sync collisions between Android local DB and Supabase PostgreSQL.*

## Decision Records

### Decision: Four-Repository Split with Dedicated Spec Repo (2026-11-17, 404 Not Found)
- **Status:** accepted
- **Context:** Multi-platform development (Web, API, Android) requires shared contracts, schemas, and release governance.
- **Choice:** Separate repositories (`found-it-specs`, `found-it-web`, `found-it-api`, `found-it-android`) under parent workspace `found-it-ecosystem/`.
- **Alternatives:** Monorepo containing all apps and docs.
- **Consequences:** Independent weekly release tags (`WFI`, `BFI`, `AFI`, `SFI`), requiring atomic cross-repo commits when contracts change (see 04 #1).

### Decision: API-Mediated Supabase Architecture (2026-11-17, 404 Not Found)
- **Status:** accepted
- **Context:** `found-it` requires strict location fuzzing, no per-user trails, and non-public moderation strike counts.
- **Choice:** Route all Web and Android client requests through `found-it-api` rather than exposing raw Supabase tables directly to client SDKs.
- **Alternatives:** Direct client-to-Supabase queries relying solely on client-side filtering and Postgres RLS.
- **Consequences:** Centralizes business logic and privacy enforcement in `found-it-api` at the cost of maintaining REST/HTTP contract parity across three codebases.

## Ranked Technical Debt & Risk Register

1. **Unscaffolded Application Repos (Verified):** `found-it-web`, `found-it-api`, and `found-it-android` currently contain only `AGENTS.md` while Procedure 4 (`business-logic`) and Procedure 6 (`db-schema`) are completed first.
2. **Cross-Repo Contract Drift Risk (Inferred):** Without shared TypeScript/Kotlin codegen yet, schema changes in `found-it-specs` must be manually synchronized with `found-it-api`, `found-it-web`, and `found-it-android` (see 04).
