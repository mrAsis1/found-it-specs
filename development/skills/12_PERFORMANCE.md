# 12 — Performance

**Purpose:** Define performance boundaries, expected hot paths, and deliberate tradeoffs for `found-it`.

**Confidence note:** verified against `found-it-specs@42f8851` on 2026-11-17 (Planning Phase — pre-implementation). The code wins (see 16).

## Expected Hot Paths

1. **Hyperlocal Active Feed Query (`GET /api/v1/posts`):**
   - Opened daily by campus/local users either to consume or to contribute.
   - Must filter by bounding box / approximate zone, `moderation_status = 'active'`, and `expires_at > now()`.
   - **Required Index (Procedure 6):** Composite index on `(moderation_status, expires_at, fuzzed_lat, fuzzed_lng)` and unique index on `post_uuid`.
2. **Retention Expiration & Cleanup:**
   - Rather than running heavy synchronous deletes on every read, filter `expires_at > now()` at query time and run scheduled batch archival/purging for expired records.

## Hard Limits to Enforce in MVP

- **Pagination:** All list endpoints in `found-it-api` must enforce a strict `LIMIT` (e.g., default 25, max 100 items per request). *Miss → Unbounded table scans as community posts accumulate.*
- **Image Uploads:** Compress and strip EXIF metadata from item/sighting photos before storage (max 2 MB per image) so mobile users on campus cellular connections can load feeds quickly.

## Deliberate Inefficiencies to Leave Alone

- **API Mediation Overhead (`Client → found-it-api → Supabase`):** Passing requests through `found-it-api` adds one network hop compared to direct browser-to-Supabase queries. Leave this hop intact—it is required by `found-it-api/AGENTS.md` and enforces server-side location fuzzing and privacy compliance (see 01, 09).
