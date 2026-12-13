# 11 — Testing

**Purpose:** Document current test coverage, verification gates across `main`, `beta`, and `release`, and required manual drills for `found-it`.

**Confidence note:** verified against `found-it-specs/development/git-guidelines.md` and workspace state on 2026-11-17 (Planning Phase — no runtime test suites exist yet). The code wins (see 16).

## Honest Coverage Status (2026-11-17)

- **Current automated tests:** None yet. The project is in CSci 135 Module 2 (Software Planning and Analysis — Procedures 2–4).
- **Current verification method:** Specification review, schema idempotency validation (Procedure 6), and git-guideline compliance checks.

## Stage Verification Gates

| Branch / Stage | Owner | Required Verification |
|---|---|---|
| `main` (Unit Testing) | Developers | Unit tests for coordinate fuzzing, TTL expiration calculation, role authorization, and schema idempotency (`v1.x.y.sql` runs twice without error). |
| `beta` (System Testing) | QA Team | End-to-end validation against `analysis/business-logic-v1.x.md` requirements and Required Solution Layers (privacy, retention, no rewards, strike moderation). |
| `release` (Integration Testing) | Independent Testers | Testing of published release bundles across `a` (alpha), `b` (beta), and `rc` (release candidate) stages. |

## What Must Be Tested First When Code Lands

1. **Coordinate Fuzzing Determinism & Bounds:** Verify that raw GPS coordinates passed to `found-it-api` are truncated/snapped before DB insertion and never returned at residential precision.
2. **Retention Cutoff Enforcement:** Verify that posts where `expires_at <= now()` never appear in `GET /api/v1/posts` for `Guest` or `Contributor` roles.
3. **Dual-Key Integrity (`*_uuid`):** Verify that inserting and syncing records from client to server uses `<entity>_uuid` for all foreign keys and never relies on server `id`.
4. **Role Access Matrix (`Levels A–E`):** Verify that every endpoint enforces the exact access column from the `MVP Features and Access` table in `analysis/business-logic-v1.x.md`.
