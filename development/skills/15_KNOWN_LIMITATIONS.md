# 15 — Known Limitations

**Purpose:** Track current gaps, planning-stage constraints, and deferred features ordered by how likely they are to surprise an engineer jumping into `found-it-ecosystem`.

**Confidence note:** verified against workspace state on 2026-11-17. The code wins (see 16).

## Current Limitations (Ordered by Surprise Likelihood)

1. **`found-it-ecosystem/` Is Not a Git Repository (Verified):**
   - The parent folder `found-it-ecosystem/` holds root `AGENTS.md` and `handoff.md`, while the four child folders (`found-it-specs`, `found-it-web`, `found-it-api`, `found-it-android`) are independent Git repositories. Running `git` in the root folder will fail (see 05 #1, 06 #1).
2. **Application Repositories Are Currently Documentation-Only (Verified):**
   - During CSci 135 Module 2 (Planning & Analysis), `found-it-web`, `found-it-api`, and `found-it-android` contain only `AGENTS.md`. Application scaffolding begins after business logic (`Procedure 4`), environmental scanning (`Procedure 5`), and database schema (`Procedure 6`) are baselined.
3. **`development/git-guidelines.md` Uses `found-it-app` for Android Commit Scopes vs `found-it-android` for Repo Name (Verified):**
   - Per `found-it-specs/development/git-guidelines.md`, the repository folder is `found-it-android/`, the release tag prefix is `AFI`, and the commit scope convention uses `found-it-app:` / `found-it-app/<feature>:`. Keep this distinction in mind when writing commit messages for `found-it-android`.
4. **Deliberately Deferred Features (Out of MVP Scope):**
   - Real-time user-to-user freeform chat (replaced in MVP by structured claim/handover verification to prevent harassment and reduce time-to-market).
   - AI/ML image auto-classification of lost items (deferred; MVP uses contributor-selected category tags and structured item attributes).
   - Push notifications via background geofencing (deferred; violates no-per-user-trails privacy posture if done via continuous tracking).

## Ranked Redesign / Evolution Candidates (Post-MVP)

1. Shared OpenAPI / TypeScript schema codegen from `found-it-specs` into `found-it-api`, `found-it-web`, and `found-it-android` to automate Lockstep Set #2 and #3 (`04`).
2. Automated pg_cron job in Supabase to hard-purge expired sightings past the retention window.
