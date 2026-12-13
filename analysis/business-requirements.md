# Business Requirements

TITLE: Development of a Web-based Crowdsourced Lost-and-Found and Hyperlocal Item Sighting Platform using React, TypeScript, and Supabase for Campus and Local Communities
TEAM: 404 Not Found

## Requirements

```
# Requirements Determination

## User Requirements
1. The users can sign up, sign in, and sign out securely using Google Sign-In.
2. Administrators will be able to manage user accounts, roles, and campus or local zones.
3. The users can browse and filter active, non-expired lost, found, and sighting posts on an approximate map and feed.
3.1. Guests can view approximate zone pins and summaries without accessing private claim details.
4. The users can publish location-fuzzed, time-limited lost-item, found-item, and hyperlocal sighting posts.
4.1. The app will automatically strip photo EXIF metadata, snap coordinates to approximate zones, and assign default post expiration windows.
5. The users can confirm active sightings and submit structured ownership verification or drop-off claims without monetary rewards.
6. The users can flag inaccurate or abusive posts so moderators can issue internal community-guideline hits without public scores.
7. The users can view Data Privacy Act compliance disclosures, delete their own posts, and manage explicit data-resale consent.
8. Administrators will be able to manage institutional lost-and-found desk subscriptions, onboarding configurations, local campus sponsor banners, and threshold-aggregated reports.
---
-1. The system will maintain consistent responsive performance across mobile web browsers and Android devices.
-2. The system will permanently anonymize or purge expired post records past the maximum retention window without leaving per-user location trails.
-3. The app will support multi-campus white-label branding configurations for institutional partners in a later release.
-4. The app will provide guided onboarding tooltips and online help for first-time contributors.
-5. The system will enforce automated unit, integration, and privacy regression checks across all client and API deployments.

## Functional Requirements
1. Google Sign-In Authentication: The system shall allow the users to register, sign in, and sign out securely via Google Sign-In and Supabase Auth.
2. Account and Role Management: The system shall allow the users to view accounts, assign user levels, and restrict offending contributors when authorized as administrators.
2. Zone and Category Configuration: The system shall allow the users to create and update approximate campus zones and item categories when authorized as administrators.
3. Hyperlocal Feed and Map Browsing: The system shall allow the users to filter active, non-expired lost, found, and sighting posts by type, category, and approximate zone.
3.1. Guest Summary Access: The system shall allow the users to view fuzzed zone pins and truncated post summaries without an active login.
4. Location-Fuzzed Post Creation: The system shall allow the users to submit lost, found, and sighting posts with category tags, optional photos, and approximate zone pins.
4.1. Metadata Stripping and Retention TTL: The system shall allow the users to rely on automatic server-side EXIF removal, coordinate fuzzing, and post expiration assignment.
5. Sighting Confirmation: The system shall allow the users to mark active hyperlocal sightings as still present to refresh visibility.
5. Structured Claim Resolution: The system shall allow the users to submit ownership verification answers or drop-off desk confirmations without bounties or credits.
6. Community Post Flagging: The system shall allow the users to flag posts that violate community guidelines and automatically quarantine posts reaching three flags.
6. Guideline-Hit Moderation: The system shall allow the users to review quarantined posts and record internal guideline strikes when authorized as moderators.
7. Privacy and Consent Management: The system shall allow the users to inspect retention policies, delete their own active posts, and toggle explicit data-resale consent.
8. Institutional Desk and Sponsor Management: The system shall allow the users to configure institutional desk subscriptions, campus sponsor banners, and k-anonymous reports when authorized as administrators.
```
