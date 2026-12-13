# 05 — Debugging Playbook

**Purpose:** Fast diagnostic shortcuts, log locations, and exact symptom-to-cause lookups across `found-it-ecosystem`.

**Confidence note:** verified against `found-it-specs@42f8851` on 2026-11-17 (Planning Phase baseline; expand as runtime services land). The code wins (see 16).

## Where the Logs and State Live

| Component | Inspection Command / Location |
|---|---|
| All 4 Git Repositories | `foreach ($d in @("found-it-android","found-it-api","found-it-specs","found-it-web")) { git -C $d status -s; git -C $d log -n 2 --oneline }` |
| Supabase PostgreSQL | Supabase Dashboard → Database → Logs / Postgres Logs (once provisioned in Procedure 6+) |
| `found-it-api` | Terminal stdout/stderr of local Node/TS server (never log PII or raw coordinates) |
| `found-it-web` | Browser DevTools Console & Network tab (`http://localhost:<port>`) |
| `found-it-android` | Android Studio Logcat filtered by package name |

## Symptoms by Exact Message

### 1. `fatal: not a git repository (or any of the parent directories): .git`
- **Cause (Most Frequent):** Running `git` commands directly inside the parent workspace `found-it-ecosystem/` instead of targeting one of the 4 child repositories (`found-it-specs`, `found-it-web`, `found-it-api`, `found-it-android`).
- **Diagnostic Shortcut:** Run `git -C found-it-specs status` or `cd` into the specific child repository before running `git`.

### 2. `fatal: your current branch 'main' does not have any commits yet`
- **Cause:** Repository was newly initialized without an initial commit.
- **Diagnostic Shortcut:** Check `git -C <repo> branch -a` and `git -C <repo> log -n 1` (see 06 #1).

### 3. Foreign key violation on `*_uuid` during local-to-server sync (Anticipated — Procedure 6+)
- **Cause:** Client or API attempted to link records using server-only `id` (`BIGINT`) or inserted a child record before its parent `*_uuid` existed in Supabase.
- **Diagnostic Shortcut:** Verify that every foreign key column ends in `_uuid` and references `<parent_table>(<entity>_uuid)`, never `<parent_table>(id)` (see 07).

## Useful Multi-Repo Commands (PowerShell)

```powershell
# Check status across all 4 repos at once
foreach ($dir in @("found-it-android", "found-it-api", "found-it-specs", "found-it-web")) {
    Write-Host "=== $dir ==="
    git -C $dir status -s
}

# Verify commit subject length (must be <= 50 chars per development/git-guidelines.md)
foreach ($dir in @("found-it-android", "found-it-api", "found-it-specs", "found-it-web")) {
    $msg = git -C $dir log -1 --pretty=%s
    Write-Host "$dir ($($msg.Length) chars): $msg"
}
```
