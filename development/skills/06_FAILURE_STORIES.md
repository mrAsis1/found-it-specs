# 06 — Failure Stories

**Purpose:** Record real incidents, near-misses, and setup traps in `found-it-ecosystem` so engineers never repeat them.

**Confidence note:** verified against `git log` across all 4 repositories on 2026-11-17. The code wins (see 16).

## Incidents

### Incident #1 — Empty Repositories With Unborn `main` Branch on Initial Clone (2026-11-17)
- **Confidence:** Verified (`found-it-android@5a8596c`, `found-it-api@42f8851`, `found-it-specs@42f8851`, `found-it-web@0911b43`).
- **What happened:** All four repositories were cloned into `found-it-ecosystem/` with `origin` remotes configured, but `git log` failed with `fatal: your current branch 'main' does not have any commits yet` and no remote `main` branch existed on GitHub.
- **Why:** Repositories were created on GitHub without initializing a commit, and `found-it-ecosystem/` itself is a parent workspace directory rather than a git repository.
- **How it was found:** Running `git status` at the workspace root failed with `not a git repository`, and running `git -C <repo> log` showed an unborn `main` branch in all four child folders.
- **Fix:** Created root commits (`git -C <repo> commit --allow-empty -m "Initial commit"`) and pushed `main` with upstream tracking (`git -C <repo> push -u origin main`) across all four repositories before adding project files.
- **Lesson:** Always verify both parent workspace boundaries and per-repo branch tracking (`git -C <repo> status -sb`) before executing multi-repo atomic pushes (linked from 05 and 16 #2).
