# 02 — Project Structure

**Purpose:** Navigate the `found-it-ecosystem` multi-repository workspace, know where new files belong, and follow naming conventions that carry architectural meaning.

**Confidence note:** verified against workspace tree and `found-it-specs@42f8851` on 2026-11-17. The code wins (see 16).

## Annotated Workspace Tree

```text
found-it-ecosystem/                   # Parent local agent workspace (NOT a git repo itself)
├── AGENTS.md                         # Root agent entry point; points to all repo AGENTS.md & skills
├── handoff.md                        # Senior engineer knowledge-transfer specification
├── found-it-specs/                   # Git repo (Prefix: SFI) — Specifications & governance
│   ├── AGENTS.md                     # Repo role description
│   ├── planning/                     # MVP focus, scope, sense-making, feasibility
│   │   ├── sense-making-prompt.md    # Earlier environmental scanning prompt instructions
│   │   ├── sense-making.csv          # Verified STEEPLE findings & APA 7th references
│   │   └── sense-making.md           # Environmental scanning deliverable
│   ├── analysis/                     # Business logic, requirements, use cases
│   │   ├── business-logic-v1.0.md
│   │   ├── business-logic-v1.1-proposed.md
│   │   └── business-logic-v1.1.md
│   ├── design/                       # Architecture, DB schema, design choices
│   │   ├── db-design-choices.md
│   │   └── db-schema/v1.0.0.sql
│   ├── development/                  # Engineering guides, skills, git rules
│   │   ├── git-guidelines.md
│   │   └── skills/                   # Living engineering handbook (00_INDEX.md .. 16_ENGINEERING_PRINCIPLES.md)
│   ├── deployment/.gitkeep           # Environment & release rules
│   ├── testing/.gitkeep              # Test cases & traceability audits
│   └── maintenance/.gitkeep          # Handoff guides & product glossary
├── found-it-web/                     # Git repo (Prefix: WFI) — React + TypeScript front-end & compliance UI
│   └── AGENTS.md                     # Repo role description
├── found-it-api/                     # Git repo (Prefix: BFI) — Back-end API mediating Supabase & clients
│   └── AGENTS.md                     # Repo role description
└── found-it-android/                 # Git repo (Prefix: AFI) — Android mobile client
    └── AGENTS.md                     # Repo role description
```

## Where Things Go (and Must Not Go)

| Artifact | Must Go In | Must Never Go In |
|---|---|---|
| Business requirements & revisions | `found-it-specs/analysis/business-logic-v1.x.md` | Application repos (`-web`, `-api`, `-android`) |
| SQL schema snapshots & migrations | `found-it-specs/design/db-schema/v1.x.y.sql` | Unversioned ad-hoc scripts outside `found-it-specs` |
| Environmental scanning outputs | `found-it-specs/planning/` | Root of `found-it-specs/` |
| Regulatory compliance pages (DPA, consent, privacy policy) | `found-it-web/` | Hardcoded Android-only views without web parity |
| Supabase service-role interactions & privacy filters | `found-it-api/` | `found-it-web/` or `found-it-android/` client bundles |
| Root workspace instructions (`AGENTS.md`, `handoff.md`) | `found-it-ecosystem/` | Inside an individual child repo (except repo-specific `AGENTS.md`) |

## Naming Conventions That Carry Meaning

1. **Repository Names (`found-it-<product>`):** Always lowercase `kebab-case` prefixed with the approved project code name (`found-it`).
2. **Spec Versioning (`analysis/business-logic-v1.0.md` → `v1.1-proposed.md` → `v1.1.md`):** `-proposed` denotes an unapproved candidate awaiting human review; never treat `-proposed` as the active baseline for schema generation until approved into `v1.1.md`. *Miss → Generating database tables for unapproved features.*
3. **Database Schema Versioning (`v1.0.0.sql`):**
   - Patch bump (`v1.0.0` → `v1.0.1`): Forward migration when a developer/agent adds or alters tables.
   - Minor bump (`v1.0.0` → `v1.1.0`): Full SQL snapshot exported from Supabase to local.
4. **Database Keys (`id` vs `<entity>_uuid`):**
   - `id`: Server-only internal primary/indexing key (`BIGSERIAL` or `BIGINT GENERATED ALWAYS AS IDENTITY`).
   - `<entity>_uuid` (e.g., `user_uuid`, `post_uuid`, `category_uuid`): Canonical `UUID` identifier used for all foreign key relationships (`*_uuid`) across both server and local (Android) databases.
