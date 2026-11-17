# Business Logic

> Development of a Web-based Crowdsourced Lost-and-Found and Hyperlocal Item Sighting Platform using React, TypeScript, and Supabase for Campus and Local Communities

- Allowed Platforms: Web, Android

## Project Details

- Company/Startup/Team Name: `404 Not Found`
- Project Code Name: `found-it`
- Project Short Code: `FI`
- Short Description: `A privacy-first, crowdsourced lost-and-found and hyperlocal item sighting platform with location-fuzzed pins and auto-expiring posts for campus and local communities.`
- Long Description: `found-it (FI), developed by 404 Not Found, is a community-powered web and Android platform where students, staff, and local residents contribute and discover time-limited lost-item alerts, found-item reports, and hyperlocal sightings (such as unattended belongings, community resource availability, or local points of interest). Built around practical daily utility and social cooperation rather than commercial vendors or financial rewards, found-it routes all client requests through a dedicated backend API (found-it-api) connected to Supabase PostgreSQL. The platform enforces privacy and safety by design—snapping pins to approximate zones, stripping photo EXIF metadata, auto-expiring posts on strict retention schedules, preventing per-user location trails, enforcing k-anonymity aggregation thresholds on analytics, and moderating abuse through internal community-guideline hits rather than public reputation scores.`

## User Levels

> Note: Modify/rename the list of users based on the actual users that you expect to use the system.

| User Level              | Description |
| ----------------------- | ----------- |
| A. System Administrator | Maintains and overrides system/server configurations, manages retention-purge schedules and API rate limits, and performs regular database backups. |
| B. Administrator        | Manages general system settings (campus/community zones, item categories, TTL defaults) and generates periodic, aggregation-thresholded ($k \ge 5$) system analytics and reports. |
| C. Moderator            | Reviews community-flagged posts and disputed claims, verifies guideline violations, and issues or revokes internal community-guideline hits (strikes) without public shaming. |
| D. Contributor          | Authenticated community members (via Google Sign-In) who publish lost/found/sighting posts, confirm active sightings ("Still There"), submit ownership verification claims, and flag guideline violations; restricted automatically if internal guideline hits reach the strike threshold. |
| E. Guest                | Unauthenticated visitors who can browse the approximate, fuzzed public map/feed and read regulatory compliance disclosures, but cannot view full claim details or submit posts/confirmations without signing in. |

## System Requirements

1. **Google Sign-In & Role Resolution:** The app shall allow users to authenticate using Google Sign-In integration via Supabase Auth and enforce role-based access control across Guest (`E`), Contributor (`D`), Moderator (`C`), Administrator (`B`), and System Administrator (`A`) levels.
2. **Location-Protected, Time-Limited Post Creation:** The app shall allow Contributors to create `Lost`, `Found`, and `Sighting` posts containing a category, zone label, optional EXIF-stripped photo, and server-fuzzed coordinates (~100m–250m approximate zone), automatically assigning a mandatory expiration timestamp (`expires_at`: 24h default for Sightings; 14d default for Lost/Found).
3. **Hyperlocal Feed & Approximate Map Discovery:** The app shall allow users to browse, search, and filter active, non-expired posts by post type (`Lost`, `Found`, `Sighting`), item category, and approximate campus/community zone, restricting sensitive claim details to authenticated users.
4. **Practical Sighting Confirmation & Anti-Fraud Claim Resolution:** The app shall allow Contributors to confirm active sightings ("Still There" timestamp refresh) and resolve `Found` items using a structured ownership-verification prompt or designated safe drop-off location, operating strictly without monetary, credit, or convertible rewards.
5. **Automated Retention Cutoff & Zero User Trails:** The app shall automatically exclude expired or resolved posts from public feeds, detach reporter identity from historical pins after retention limits, and never store or expose continuous per-user location trails.
6. **Flagging & Strike-Based Moderation (No Visible Reputation):** The app shall allow Contributors to flag abusive or inaccurate posts (auto-quarantining posts at 3 distinct flags) and enable Moderators to adjudicate flags by applying internal community-guideline hits (`guideline_strikes`) that throttle or suspend repeat offenders without displaying public karma or reputation scores.
7. **Regulatory Compliance & Explicit Consent Center (`found-it-web`):** The app shall provide a dedicated Data Privacy Act (RA 10173) compliance interface allowing users to inspect data retention rules, delete their own active posts immediately, and manage an explicit, revocable opt-in consent toggle (defaulting to `FALSE`) before any data can ever be considered for resale.
8. **Thresholded Analytics & System Administration:** The app shall allow Administrators to manage categories/zones and export periodic community reports that suppress any data slice below the minimum aggregation threshold ($k < 5$), while allowing System Administrators to override server configurations and execute database backups.

## Required Solution Layers

1. **Security and privacy by design:** Philippine Data Privacy Act of 2012 (RA 10173) compliance, server-side location protection (coordinate fuzzing to approximate zones + EXIF stripping), strict retention limits (auto-expiring posts via `expires_at`), no per-user movement trails, aggregation thresholds ($k \ge 5$) on all analytics reports, and explicit opt-in consent (default `FALSE`) for any data resale (with data resale treated as the last-resort revenue option).
2. **Non-financial, strike-moderated community integrity:** Enforcement works exclusively through internal community-guideline hits (`guideline_strikes`) instead of visible reputation or karma scores, and user engagement relies strictly on practical and social payoffs with zero monetary, credit, or convertible rewards.

## MVP Features and Access

> See the User Levels table for reference.

| Feature               | Access      |
| --------------------- | ----------- |
| 1. Approximate Zone Feed, Category Filtering & Regulatory Compliance View | A,B,C,D,E   |
| 2. Google Sign-In Authentication, Privacy Settings & Explicit Consent Toggle | A,B,C,D     |
| 3. Location-Fuzzed, Time-Limited Post Creation (`Lost`, `Found`, `Sighting`) | A,B,C,D     |
| 4. Sighting Confirmation ("Still There") & Structured Claim / Drop-off Resolution | A,B,C,D     |
| 5. Community Post Flagging, Quarantine Review & Guideline-Hit Moderation Queue | A,B,C       |
| 6. Zone/Category Management & Aggregation-Thresholded ($k \ge 5$) Analytics Reports | A,B         |
| 7. Server Configuration Overrides, Retention Purge Controls & Database Backups | A           |

## Notes
- **Dual-Key Database Convention:** All database tables across local (`found-it-android`) and server (`Supabase PostgreSQL`) storage must use `<entity>_uuid` (`UUID`) for foreign keys and cross-system sync, while the server-only `id` (`BIGINT`) is used strictly for internal indexing.
- **API Mediation Boundary:** All client traffic from `found-it-web` and `found-it-android` routes through `found-it-api`, which enforces coordinate fuzzing, TTL clamping, and strike checks before interacting with Supabase.
- **Strict MVP Scope Discipline:** Freeform user-to-user chat, continuous background GPS tracking, AI image recognition, and financial/token rewards are intentionally excluded from the MVP to protect user privacy and accelerate time-to-market.
