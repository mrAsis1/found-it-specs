# 08 — API

**Purpose:** Define the contract conventions for `found-it-api`, which mediates all communication between the Supabase database API and the `found-it-web` / `found-it-android` clients.

**Confidence note:** verified against `found-it-api/AGENTS.md` and `found-it-specs@42f8851` on 2026-11-17 (Planning Phase). The code wins (see 16).

## Architectural Role of `found-it-api`

Per `found-it-api/AGENTS.md`, `found-it-api` is the back-end web application that communicates between the Supabase database API and the web/Android clients for `found-it`.

- **Why clients go through `found-it-api`:**
  1. Enforces server-side coordinate fuzzing before coordinates ever reach the database or other clients.
  2. Strips internal server-only `id` columns and internal moderation strike counts from public responses.
  3. Enforces aggregation thresholds (suppressing analytics slices with too few records to prevent re-identification).
  4. Enforces role-based access across the 5 user levels (`A` System Administrator, `B` Administrator, `C` Moderator, `D` Contributor, `E` Guest).

## Response Envelope Standard

All `found-it-api` JSON endpoints should return a consistent envelope:

```json
{
  "ok": true,
  "data": { "post_uuid": "..." },
  "meta": { "timestamp": "2026-11-17T09:56:00Z" }
}
```

On error:

```json
{
  "ok": false,
  "error": {
    "code": "RATE_LIMITED_OR_RESTRICTED",
    "message": "Your account is temporarily restricted due to community guideline hits."
  }
}
```

## Planned Route Inventory & Access Levels

| Endpoint Group | Method | Minimum User Level | Purpose |
|---|---|---|---|
| `/api/v1/auth/google` | `POST` | `E` (Guest → `D` Contributor) | Exchange/verify Google Sign-In token via Supabase Auth |
| `/api/v1/posts` | `GET` | `E` (Guest - limited view) / `D` (Contributor - full active feed) | List non-expired lost, found, and hyperlocal sighting posts with fuzzed pins |
| `/api/v1/posts` | `POST` | `D` (Contributor) | Create a time-limited, location-fuzzed lost/found/sighting post |
| `/api/v1/posts/:post_uuid/confirm` | `POST` | `D` (Contributor) | Confirm an active sighting or submit a practical claim/recovery verification |
| `/api/v1/posts/:post_uuid/flag` | `POST` | `D` (Contributor) | Flag a post for community-guideline violation |
| `/api/v1/moderation/flags` | `GET`, `PATCH` | `C` (Moderator) | Review flagged posts and record community-guideline hits |
| `/api/v1/admin/analytics` | `GET` | `B` (Administrator) | View k-anonymized, aggregation-thresholded community reports |
| `/api/v1/sysadmin/config` | `GET`, `PUT` | `A` (System Administrator) | Override system/server configurations and trigger/verify backups |

## Common Mistakes to Avoid

- **Leaking `id` or `reporter_uuid` publicly:** Public feed responses must identify records by `post_uuid` and never expose a linkable history of all locations a specific user has visited (*no per-user trails*).
- **Trusting client-supplied `expires_at` past the maximum TTL:** `found-it-api` must clamp `expires_at` to the maximum allowed retention window for that post type.
