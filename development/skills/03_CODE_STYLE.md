# 03 — Code Style

**Purpose:** Maintain uniform code, documentation, and commit hygiene across `found-it-specs`, `found-it-web`, `found-it-api`, and `found-it-android`.

**Confidence note:** verified against `found-it-specs/development/git-guidelines.md` and `found-it-specs@42f8851` on 2026-11-17. The code wins (see 16).

## Comment Philosophy

- **Write the *why* at the line, never the *what*.** Any engineer can read `lat = Math.round(lat * 1000) / 1000`. Only a comment explains: `// Snap to ~110m grid to satisfy location-protection layer and prevent residential pinpointing`.
- **Tag non-obvious constraints** with searchable markers:
  - `// PRIVACY:` — enforces a Required Solution Layer (location protection, retention limit, aggregation threshold, no user trail).
  - `// LOCKSTEP:` — names the companion file(s) in `found-it-specs`, `found-it-api`, `found-it-web`, or `found-it-android` that must change together (see 04).

## Naming Conventions

| Layer | Convention | Example |
|---|---|---|
| SQL tables & columns | `snake_case`, plural tables, `*_uuid` foreign keys | `item_posts`, `reporter_uuid`, `expires_at` |
| TypeScript (`-web`, `-api`) | `camelCase` variables/functions, `PascalCase` types/components, `UPPER_SNAKE_CASE` constants | `fuzzCoordinates()`, `SightingPost`, `MAX_RETENTION_HOURS` |
| Android (`-android`) | Kotlin standard (`camelCase` members, `PascalCase` classes, `snake_case` XML/resource IDs) | `SightingRepository`, `post_uuid` |
| Specification files | `kebab-case` with explicit version suffix where versioned | `analysis/business-logic-v1.0.md`, `development/git-guidelines.md` |

## Error Handling & Logging

- **Never log raw GPS coordinates, OAuth tokens, or PII.** Log `post_uuid` and fuzzed grid cell IDs instead. *Miss → Per-user location trails leak into server logs, violating Required Solution Layers.*
- **Return structured API errors** from `found-it-api` with machine-readable error codes and user-safe messages (see 08).

## Anti-Patterns (Banned and Why)

1. **Using server `id` as a foreign key or API identifier.**
   - *Cost:* Breaks offline synchronization on `found-it-android` and leaks sequential record volume. Always use `*_uuid` (see 07).
2. **Storing or displaying public karma/reputation scores or financial bounties.**
   - *Cost:* Directly violates CSci 135 Design Guidelines and Required Solution Layers. Moderation must use internal community-guideline hits (`strike_count`) only.
3. **Generic commit scopes (`ui:`, `api:`, `fix:`, `update:`).**
   - *Cost:* Fails `found-it-specs/development/git-guidelines.md` audit and obscures which ecosystem product changed.

## Commit Conventions (Strict)

Every commit across all four repositories must follow `found-it-specs/development/git-guidelines.md`:

```text
scope: Imperative summary
```

- **Hard length limit:** Subject line must be **50 characters or fewer**, sentence case (capitalize only the first word after `scope: `), imperative mood (`Add`, `Define`, `Fix`, `Revise`), and **no trailing period**.
- **Valid Scopes:**
  - Product/feature: `found-it-api/<feature>:`, `found-it-web/<feature>:`, `found-it-app/<feature>:`, `found-it-specs/<feature>:`
  - Cross-feature product: `found-it-api:`, `found-it-web:`, `found-it-app:`, `found-it-specs:`
  - Spec-kind (in `found-it-specs`): `found-it-specs/requirements:`, `found-it-specs/design:`, `found-it-specs/schema:`, `found-it-specs/contracts:`
  - General fallback: `db:`, `config:`, `test:`, `docs:`, `ci:`, `deps:`
- **No AI Attribution:** Never add any AI agent as `Co-authored-by`, author, or committer on commits, tags, releases, or PRs (`development/git-guidelines.md` Part 1). *Miss → Immediate repository compliance violation.*
