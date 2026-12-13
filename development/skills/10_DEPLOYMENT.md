# 10 — Deployment & Release Versioning

**Purpose:** Govern branch promotions (`main` → `beta` → `release` → production), weekly build tags, and cross-repository release order for `found-it`.

**Confidence note:** verified against `found-it-specs/development/git-guidelines.md` on 2026-11-17. The code wins (see 16).

## Ecosystem Tag Prefixes

Every repository shares the ecosystem short code `FI`:

| Repository | Product | Tag Prefix | First Release Tag |
|---|---|---|---|
| `found-it-specs` | Specifications | `SFI` | `SFI.01.0.001` |
| `found-it-api` | Back-end API | `BFI` | `BFI.01.0.001` |
| `found-it-web` | Web Front-end | `WFI` | `WFI.01.0.001` |
| `found-it-android` | Android App | `AFI` | `AFI.01.0.001` |

## Cross-Component Deployment Order

When shipping a cross-cutting change, deploy or promote in strict dependency order:

1. **`found-it-specs` (`SFI`):** Finalize and commit `analysis/business-logic-v1.x.md` and `design/db-schema/v1.x.y.sql`.
2. **Supabase PostgreSQL:** Apply the idempotent SQL migration (`v1.x.y.sql`) and verify schema integrity.
3. **`found-it-api` (`BFI`):** Deploy backend API changes supporting the new schema while maintaining backward compatibility for active clients.
4. **`found-it-web` (`WFI`) & `found-it-android` (`AFI`):** Ship client updates consuming the new `found-it-api` endpoints.
- **Miss →** Deploying `found-it-web` or `found-it-android` before `found-it-api` and database migrations causes immediate `404`/`500` errors on new endpoints.

## Maturity-Based Branching Model

```text
main (Dev + Unit Tests) ──► beta (QA System Testing) ──► release (Alpha/Beta/RC Bundle Testing) ──► Production
```

1. **`main`:** Active feature development and developer unit testing. Never cut release tags from `main` once `release` exists for candidate testing.
2. **`beta`:** QA validates the system against major product claims in `analysis/business-logic-v1.x.md`.
3. **`release`:** Bundled builds published for independent integration testing (`a` → `b` → `rc`, with defect iterations `a2`, `b2`, `rc2`).

## Weekly Release Tag Checklist (`<prefix>.0X.Y.00Z`)

- [ ] Is it **Friday 5:00 PM or later** on the local clock (or a completed past ISO week)? **Never tag an ongoing week before Friday 5:00 PM.**
- [ ] Did the repository have at least one commit during that ISO week (Monday–Sunday)? **No commits = no tag and no consumed build number.**
- [ ] Does `001` anchor to the ISO week of the repository's very first commit?
- [ ] After creating the annotated tag, did you record the tag, ISO week, release date, and commit hash in `found-it-specs/development/git-guidelines.md` (see 04 #4)?
