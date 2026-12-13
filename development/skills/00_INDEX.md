# 00 — Index

**Purpose:** Reading order by task, inventory of every skills document with its last-verified date, contribution rules, and changelog.

**Confidence note:** verified against `found-it-specs@42f8851`, `found-it-api@42f8851`, `found-it-web@0911b43`, `found-it-android@5a8596c` on 2026-11-17. The code wins (see 16).

## Reading Order by Task

| Task | Read in order |
|---|---|
| First day / onboarding | `01_ARCHITECTURE` → `02_PROJECT_STRUCTURE` → `03_CODE_STYLE` → `14_DEVELOPER_WORKFLOWS` → `16_ENGINEERING_PRINCIPLES` |
| Changing business logic or database schema | `01_ARCHITECTURE` → `04_CHANGE_RULES` → `07_DATABASE` → `09_SECURITY` |
| Adding or modifying an API endpoint | `08_API` → `09_SECURITY` → `04_CHANGE_RULES` → `11_TESTING` |
| Building web or Android client features | `02_PROJECT_STRUCTURE` → `03_CODE_STYLE` → `08_API` → `09_SECURITY` |
| Debugging an incident or failed build | `05_DEBUGGING_PLAYBOOK` → `06_FAILURE_STORIES` → `15_KNOWN_LIMITATIONS` |
| Cutting a commit, branch promotion, or weekly tag | `03_CODE_STYLE` → `10_DEPLOYMENT` → `../git-guidelines.md` |

## Document Inventory

| File | Topic | Last Verified | Status |
|---|---|---|---|
| `00_INDEX.md` | Reading order, inventory, changelog | 2026-11-17 | Active (Initial baseline) |
| `INBOX.md` | Unverified field notes & contributor staging | 2026-11-17 | Active (Empty inbox) |
| `01_ARCHITECTURE.md` | Ecosystem topology, boundaries, decision records | 2026-11-17 | Active (Planning phase) |
| `02_PROJECT_STRUCTURE.md` | Multi-repo layout and file placement rules | 2026-11-17 | Active (Planning phase) |
| `03_CODE_STYLE.md` | Comment philosophy, naming, commit conventions | 2026-11-17 | Active |
| `04_CHANGE_RULES.md` | Cross-repo lockstep sets and high-risk areas | 2026-11-17 | Active |
| `05_DEBUGGING_PLAYBOOK.md` | Diagnostic shortcuts and common symptoms | 2026-11-17 | Active (Baseline) |
| `06_FAILURE_STORIES.md` | Incident reconstructions and lessons | 2026-11-17 | Active (No incidents yet) |
| `07_DATABASE.md` | Supabase PostgreSQL `id` vs `*_uuid` rules & migrations | 2026-11-17 | Active |
| `08_API.md` | `found-it-api` mediation contract & auth rules | 2026-11-17 | Active (Planning phase) |
| `09_SECURITY.md` | Privacy layers, location fuzzing, retention, DPA compliance | 2026-11-17 | Active |
| `10_DEPLOYMENT.md` | Maturity branches (`main`→`beta`→`release`) & weekly tags | 2026-11-17 | Active |
| `11_TESTING.md` | Unit, QA system (`beta`), and release (`a`/`b`/`rc`) gates | 2026-11-17 | Active |
| `12_PERFORMANCE.md` | Hyperlocal query boundaries, TTL cleanup, hot paths | 2026-11-17 | Active (Planning phase) |
| `13_DEPENDENCIES.md` | Approved stack (React, TS, Supabase, Android) & rejections | 2026-11-17 | Active |
| `14_DEVELOPER_WORKFLOWS.md` | Step-by-step recipes for multi-repo development | 2026-11-17 | Active |
| `15_KNOWN_LIMITATIONS.md` | Current planning-stage constraints and deferred items | 2026-11-17 | Active |
| `16_ENGINEERING_PRINCIPLES.md` | Core quotable engineering rules | 2026-11-17 | Active |

## How to Contribute

Add raw observations, traps, or new lockstep sets to `INBOX.md` immediately using its template, or edit the target document directly if verified against code/specs. Never delete outdated rules—mark them **Superseded (date): by what, and why** and move them to a `Retired` section.

## Changelog (Newest First)

- **2026-11-23:** Updated project structure and database skills after completing Procedure 5 (`planning/sense-making.csv` & `planning/sense-making.md`), Procedure 6 (`design/db-design-choices.md` & `design/db-schema/v1.0.0.sql`), and `2026-W47` initial weekly release tags (`AFI.01.0.001`, `WFI.01.0.001`, `BFI.01.0.001`, `SFI.01.0.001`).
- **2026-11-17:** Initial generation of `found-it-specs/development/skills/` from `handoff.md` during CSci 135 Learning Task 2 (Procedure 4.1).
