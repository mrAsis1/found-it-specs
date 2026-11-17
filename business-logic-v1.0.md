# Business Logic

> Development of a Web-based Crowdsourced Lost-and-Found and Hyperlocal Item Sighting Platform using React, TypeScript, and Supabase for Campus and Local Communities

- Allowed Platforms: Web, Android

## Project Details

- Company/Startup/Team Name: `404 Not Found`
- Project Code Name: `found-it`
- Project Short Code: `FI`
- Short Description: `A community-powered, location-pinned, time-limited lost-and-found and hyperlocal item sighting platform for campus and local communities.`
- Long Description: `found-it (FI) is a crowdsourced web and Android platform developed by 404 Not Found that enables campus and local community members to report lost belongings, log found items, and share time-limited hyperlocal sightings (such as unclaimed items, rare local finds, or live resource availability). Designed for daily utility without relying on commercial vendors or financial bait, the platform connects contributors and discoverers through approximate, location-protected pins and auto-expiring posts while enforcing strict Data Privacy Act compliance, no per-user movement trails, aggregation thresholds, and strike-based community moderation.`

## User Levels

> Note: Modify/rename the list of users based on the actual users that you expect to use the system.

| User Level              | Description |
| ----------------------- | ----------- |
| A. System Administrator | Maintains/overrides system/server configurations and performs regular backups. |
| B. Administrator        | Manages the general settings of the system and generates periodic system analytics and reports. |
| C. Moderator            | Reviews flagged lost-and-found or sighting posts, verifies community-guideline violations, and issues or lifts non-public community-guideline hits. |
| D. Contributor          | Authenticated community members who post lost/found items or hyperlocal sightings, confirm active sightings, submit item recovery claims, and flag abusive content. |
| E. Guest                | Users who do not log in, but view limited contents on the app/web (approximate, time-limited public feed without sensitive claim details). |

## System Requirements

1. The app shall allow the users to authenticate using Google Sign-In integration.
2. The app shall allow Contributors to create location-pinned, time-limited posts for lost items, found items, and hyperlocal sightings with approximate (fuzzed) coordinates and category tags.
3. The app shall allow users to browse and filter active, non-expired community posts by category, post type (Lost, Found, Sighting), and approximate campus/local zone.
4. The app shall allow Contributors to confirm ("Still There" / "Verified") active sightings and submit practical handover/claim updates to resolve found-item posts without monetary, credit, or convertible rewards.
5. The app shall automatically hide and expire posts past their retention time-to-live (TTL) window and prevent the storage or display of per-user movement trails.
6. The app shall allow Contributors to flag inappropriate or inaccurate posts and allow Moderators to enforce community rules through internal community-guideline hits instead of visible reputation scores.
7. The app shall allow Administrators to configure system parameters and generate periodic, aggregation-thresholded community analytics, while System Administrators manage server configurations and backups.

## Required Solution Layers

1. Security and privacy by design. Data Privacy Act compliance, location protection, retention limits, no per-user trails, aggregation thresholds, and consent for any data resale.
2. Enforcement works through community-guideline hits instead of visible reputation, and user engagement relies strictly on practical and social payoffs with zero monetary, credit, or convertible rewards.

## MVP Features and Access

> See the User Levels table for reference.

| Feature               | Access      |
| --------------------- | ----------- |
| 1. Public Feed & Approximate Map Browsing (Active Lost, Found & Sighting Posts) | A,B,C,D,E   |
| 2. Google Sign-In Authentication & Data Privacy / Consent Management | A,B,C,D     |
| 3. Location-Fuzzed, Time-Limited Post Creation (Lost, Found & Sighting) | A,B,C,D     |
| 4. Sighting Confirmation ("Still There") & Item Claim / Resolution Workflow | A,B,C,D     |
| 5. Community Post Flagging & Guideline-Hit Moderation Queue | A,B,C       |
| 6. System Category Settings & Aggregation-Thresholded Analytics Reports | A,B         |
| 7. Server Configuration Overrides, Retention Purge Controls & Database Backups | A           |

## Notes
- All database relationships across local (Android) and server (Supabase PostgreSQL) storage must use `*_uuid` as foreign keys, while server-only `id` is reserved strictly for internal indexing.
- The front-end web application (`found-it-web`) hosts the regulatory compliance pages (Philippine Data Privacy Act of 2012 disclosures, retention policies, and explicit opt-in consent controls), while `found-it-api` mediates all client-to-Supabase requests.
- No bounties, cash tips, points, leaderboards, or convertible tokens are permitted anywhere in the platform.
