# 14 — Developer Workflows

**Purpose:** Step-by-step recipes for common engineering tasks across `found-it-ecosystem`, linking the lockstep sets and failure stories they guard against.

**Confidence note:** verified against `found-it-specs/development/git-guidelines.md` and CSci 135 Module 2 Procedures on 2026-11-17. The code wins (see 16).

## Recipe 1 — Starting Any Task in `found-it-ecosystem`

1. Read `found-it-ecosystem/AGENTS.md` and the four child `*/AGENTS.md` files (guards against Lockstep Set #1 in `04`).
2. Read `found-it-specs/development/skills/00_INDEX.md` and follow the reading order for your task.
3. Check the git status of all four repositories before editing:
   ```powershell
   foreach ($d in @("found-it-android","found-it-api","found-it-specs","found-it-web")) {
       Write-Host "=== $d ==="; git -C $d status -sb
   }
   ```
   *(Guards against Incident #1 in `06`.)*
4. Add what surprised you to `INBOX.md`.

## Recipe 2 — Updating Business Logic (`v1.0` → `v1.1-proposed` → `v1.1`)

1. Draft initial team requirements in `found-it-specs/analysis/business-logic-v1.0.md`.
2. Analyze gaps against the CSci 135 Design Guidelines and Required Solution Layers, and write the proposal to `found-it-specs/analysis/business-logic-v1.1-proposed.md` (focus on lean MVP time-to-market; reject bloat).
3. Review `v1.1-proposed.md` with the team and decide which revisions to keep.
4. Integrate approved revisions into `found-it-specs/analysis/business-logic-v1.1.md` (guards against Lockstep Set #2 in `04`).
5. Add what surprised you to `INBOX.md`.

## Recipe 3 — Atomically Committing and Pushing Across All Repos

1. Inspect changes per repository (`git -C <repo> status -s` and `git -C <repo> diff`).
2. Group related changes into atomic commits per repository using the strict format in `found-it-specs/development/git-guidelines.md`:
   - Prefix with `found-it-specs:`, `found-it-web:`, `found-it-api:`, or `found-it-app:` (or `<product>/<feature>:`).
   - Imperative summary, sentence case, no period at the end, **≤ 50 characters total**.
   - **Never** add AI co-author trailers (`03`).
3. Verify the commit message length before pushing:
   ```powershell
   $msg = git -C <repo> log -1 --pretty=%s
   if ($msg.Length -gt 50) { Write-Error "Commit subject exceeds 50 chars: $($msg.Length)" }
   ```
4. Push each modified repository to `origin main`.
5. Add what surprised you to `INBOX.md`.
