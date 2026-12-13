# Use Case Model

TITLE: Development of a Web-based Crowdsourced Lost-and-Found and Hyperlocal Item Sighting Platform using React, TypeScript, and Supabase for Campus and Local Communities
TEAM: 404 Not Found

## Diagram

```
# Use case diagram

## Use cases
A. Authenticate user: Sign in, register, and sign out with Google
    a. Show authentication error
B. Manage accounts and zones
    b. Manage user roles
    c. Configure zones and categories
C. Browse hyperlocal feed
    d. View guest zone summary
D. Publish item post
    e. Strip EXIF and fuzz location
    f. Assign retention window
E. Confirm or claim item
    g. Confirm active sighting
    h. Submit structured claim
F. Flag and moderate posts
    i. Flag post
    j. Issue guideline strike
G. Manage privacy and consent
    k. Delete own active post
    l. Toggle data-resale consent
H. Manage institutional desks and reports
    m. Configure desk subscription and banners
    n. Generate thresholded analytics

## Actors
1. Guest
2. Contributor
3. Moderator
4. Administrator
5. System Administrator
6. Google Sign-In Service

## Generalizations

## Communications
1 -> C
2 -> {A, C, D, E, F, G}
3 -> A
4 -> A
5 -> A
A <- 6
B <- {4, 5}
F <- 3
H <- {4, 5}

## Relationships
a <- A
B -> {b, c}
d <- C
D -> {e, f}
g <- E
h <- E
i <- F
j <- F
k <- G
l <- G
H -> {m, n}

## Specifications
A:
- pre-condition: The user has an active Google account.
- post-condition: The user is signed in with their assigned role.
- exception: If Google authentication fails or the account is invalid, then show an error message on the sign-in page.
B:
- pre-condition: The administrator is signed in with administrative privileges.
- post-condition: User accounts, roles, zones, and categories are updated.
- exception: If a zone code or category slug already exists, then show a validation error on the admin dashboard.
C:
- pre-condition: At least one active, non-expired post exists in the platform.
- post-condition: The user views filtered active posts within approximate campus zones.
- exception: If no active posts match the selected filters, then show an empty state message on the feed page.
D:
- pre-condition: The contributor is signed in and not restricted by guideline strikes.
- post-condition: The fuzzed, EXIF-stripped, time-limited post is published to the active feed.
- exception: If the contributor is restricted or omits required fields, then show a submission error on the post form.
E:
- pre-condition: The target post is active and has not expired.
- post-condition: The sighting timestamp is refreshed or the ownership claim is recorded.
- exception: If the post has already expired or been resolved, then show an unavailable notice on the post detail page.
F:
- pre-condition: The contributor is signed in and views an active post.
- post-condition: The flag is recorded and a moderator issues or dismisses a community-guideline strike.
- exception: If the contributor already flagged the post, then show a duplicate flag notice on the post detail page.
G:
- pre-condition: The contributor is signed in and navigates to the privacy compliance page.
- post-condition: The contributor's post is removed or their explicit data-resale consent preference is saved.
- exception: If the post deletion request fails authorization, then show a permission error on the privacy center.
H:
- pre-condition: The administrator is signed in with institutional management privileges.
- post-condition: Desk subscriptions, sponsor banners, or k-anonymous analytics reports are updated or generated.
- exception: If an analytics slice contains fewer than five posts, then show a suppressed threshold notice on the report view.

## Basic flow
A:
1. The user opens the sign-in page. -> The Google Sign-In option loads.
2. The user selects "Sign in with Google". -> The app redirects to the Google Sign-In Service.
3. The user authorizes their account. -> {"The session token is verified.", "The user dashboard loads with their role."}
B:
1. The administrator opens the administration panel. -> The account, zone, and category lists load.
2. The administrator updates a user role or zone setting. -> {"The change is validated.", "The updated configuration is saved."}
C:
1. The user opens the public feed or map. -> Active non-expired posts with fuzzed coordinates load.
2. The user selects a post type, category, or zone filter. -> The feed updates with matching approximate pins.
3. A guest selects a pin to inspect details. -> The guest summary view displays truncated details and a sign-in prompt.
D:
1. The contributor opens the create post form. -> The post editor loads with category and zone selectors.
2. The contributor enters item details, attaches a photo, and submits. -> {"The server strips EXIF metadata and fuzzes coordinates.", "The post is saved with a default expiration window and appears on the feed."}
E:
1. The contributor opens an active post. -> The sighting confirmation and claim options load.
2. The contributor confirms the sighting or submits a claim verification answer. -> {"The confirmation count or claim record is saved.", "The post status updates on the detail view."}
F:
1. The contributor selects flag on an active post and chooses a reason. -> {"The flag is recorded.", "The post is quarantined automatically when three distinct flags are reached."}
2. The moderator opens the moderation queue and applies a guideline strike. -> {"The offending post is removed.", "The author's internal strike count increments without displaying public scores."}
G:
1. The contributor opens the regulatory compliance center on the web app. -> Retention rules, active user posts, and the consent toggle load.
2. The contributor deletes an active post or updates the data-resale consent toggle. -> {"The post is removed or the consent timestamp is updated.", "A confirmation notice displays."}
H:
1. The administrator opens institutional desk and analytics management. -> Subscription plans, sponsor banners, and zone metrics load.
2. The administrator saves a desk configuration or exports a periodic report. -> {"Subscription or banner settings are saved.", "Only aggregates meeting the minimum threshold are displayed."}
```
