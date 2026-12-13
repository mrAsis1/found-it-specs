# 13 — Dependencies

**Purpose:** Document the approved technology stack, dependency policy, and deliberately rejected libraries/services for `found-it`.

**Confidence note:** verified against CSci 135 Module 2 specification and repo `AGENTS.md` files on 2026-11-17. The code wins (see 16).

## Dependency Policy

- **Prefer platform-native or core stack primitives** over heavy third-party abstractions during MVP to accelerate time-to-market.
- **Lockfile discipline:** Once `found-it-web`, `found-it-api`, and `found-it-android` are scaffolded, commit lockfiles (`package-lock.json` / `pnpm-lock.yaml`, `gradle.lockfile`) in the same commit as manifest changes.

## Approved Core Stack

| Component | Technology | Reason |
|---|---|---|
| `found-it-web` | React + TypeScript | Required front-end stack per project title and `found-it-web/AGENTS.md`; provides type-safe UI and regulatory compliance views. |
| `found-it-api` | TypeScript / Node.js REST API + `@supabase/supabase-js` | Mediates between Web/Android clients and Supabase (`found-it-api/AGENTS.md`), sharing domain types with `found-it-web`. |
| Database & Auth | Supabase (PostgreSQL + Google Sign-In OAuth) | Required by `found-it-api/AGENTS.md` and `analysis/business-logic-v1.0.md` Requirement #1. |
| `found-it-android` | Native Android (Kotlin) | Required mobile platform (`found-it-android/AGENTS.md`) for on-the-go sighting and lost-and-found reporting. |

## Deliberate Rejections

1. **Payment Gateways / Crypto / Wallet SDKs (Stripe, PayPal, Web3):**
   - *Reason Rejected:* Strictly prohibited by CSci 135 Design Guidelines ("do not offer credit, monetary, or convertible rewards, since financial bait makes apps fail").
2. **Continuous Background Location Tracking SDKs:**
   - *Reason Rejected:* Violates the "no per-user trails" and "location protection" Required Solution Layers. Location is captured only at the moment a user explicitly pins a post and is immediately fuzzed.
3. **Third-Party Ad-Tech / Data Broker Trackers:**
   - *Reason Rejected:* Data resale must be the least option and requires explicit opt-in consent under the Required Solution Layers.
