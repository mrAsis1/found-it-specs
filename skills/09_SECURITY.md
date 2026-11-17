# 09 — Security & Privacy by Design

**Purpose:** Document the mandatory security, regulatory compliance (Philippine Data Privacy Act of 2012 / RA 10173), and Required Solution Layers for `found-it`.

**Confidence note:** verified against CSci 135 Module 2 Required Solution Layers and `found-it-specs@42f8851` on 2026-11-17. The code wins (see 16).

## Threat Model & Required Solution Layers

Because `found-it` handles location-pinned lost-and-found reports and hyperlocal sightings, naive implementation could expose users to stalking, home-address inference, false claims, or financial scams. Every layer below is mandatory:

| Required Solution Layer | Threat Mitigated | Enforcement Mechanism in `found-it` |
|---|---|---|
| **1. Location Protection** | Stalking, residential address inference, thief targeting | Coordinates are snapped/fuzzed to an approximate radius/grid (e.g., 100m–250m zone or named campus landmark) in `found-it-api` before database persistence; image EXIF GPS tags are stripped on upload. |
| **2. Retention Limits** | Permanent surveillance archives, stale clutter | Every post has a mandatory `expires_at` TTL (e.g., 24h–72h for hyperlocal sightings; up to 14–30 days for lost/found items), after which it is automatically hidden from public feeds and purged/anonymized after the retention window. |
| **3. No Per-User Trails** | Reconstructing a user's daily movement schedule | Sightings and found-item pins are stored without a public or queryable per-user location timeline; `reporter_uuid` is detached/hashed upon post expiration or resolution. |
| **4. Aggregation Thresholds** | Re-identifying individuals in sparse campus/local zones | System analytics and heatmap summaries generated for Administrators (`Level B`) suppress any cell or time bucket with fewer than $k$ distinct contributions (e.g., $k \ge 5$). |
| **5. Explicit Consent for Any Data Resale** | Unlawful commercial exploitation of community data | Data resale is the least-preferred revenue option; user accounts default to `data_resale_consent = FALSE` and require a separate, granular, revocable opt-in in `found-it-web` compliance settings. |
| **6. Strike-Based Moderation (No Visible Reputation)** | Karma farming, spam sightings, public shaming | No public points, leaderboards, or karma scores exist; abuse is controlled via internal community-guideline hits (`guideline_strikes`) that throttle or suspend offending accounts. |
| **7. Zero Financial/Convertible Rewards** | Bounty scams, extortion ("pay to get your item back"), fake posts | The platform strictly forbids monetary bounties, credits, or convertible tokens in posts and claims. |

## Authentication & Authorization Layers

1. **Google Sign-In Integration:** Authenticated users (`Levels A–D`) sign in via Google OAuth 2.0 integrated with Supabase Auth.
2. **Role Hierarchy (`A` → `E`):**
   - `A. System Administrator`: Server/system configuration overrides and backup operations.
   - `B. Administrator`: System settings and threshold-aggregated periodic analytics/reports.
   - `C. Moderator`: Reviews community flags and issues/reverts community-guideline hits.
   - `D. Contributor`: Authenticated community member who creates sightings, lost/found reports, confirmations, and claim requests.
   - `E. Guest`: Unauthenticated visitor with read-only access to a limited, fuzzed public summary view.

## Secrets Handling

- **Never commit `.env` files, Supabase `SERVICE_ROLE_KEY`, or Google OAuth client secrets** to any repository.
- Name environment variables in docs (`SUPABASE_URL`, `SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`, `GOOGLE_CLIENT_ID`), never their values.

## Security & Privacy Change Checklist

- [ ] Does this change store or return coordinates? If yes, are they fuzzed server-side in `found-it-api`?
- [ ] Could a query join records to reconstruct where a user walked over time? If yes, redesign to sever the per-user location trail.
- [ ] Does every new user-generated table have an `expires_at` retention limit?
- [ ] Does the UI expose any numeric reputation/karma or reward field? If yes, remove it immediately.
