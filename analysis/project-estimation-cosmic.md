# Project Estimation (COSMIC)

TITLE: Development of a Web-based Crowdsourced Lost-and-Found and Hyperlocal Item Sighting Platform using React, TypeScript, and Supabase for Campus and Local Communities
TEAM: 404 Not Found

## Estimate

```
# Project Estimation (Target)
found-it

## Data List
Data Group
Users
Google Accounts
Campus Zones
Item Categories
Item Posts
Sighting Confirmations
Item Claims
Moderation Flags
Institutional Desks and Banners

## Process List
Process,Functional Process,Layer,Trigger,User
Authenticate user,Verify Google Sign-In session,Back-end,User taps Sign in with Google,Contributor
Authenticate user: Show authentication error,Return sign-in failure notice,Front-end (Web),Google authentication fails,Contributor
Manage accounts and zones,Load administration workspace,Back-end,Administrator opens admin panel,Administrator
Manage accounts and zones: Manage user roles,Update user role or restriction,Back-end,Administrator changes account role,Administrator
Manage accounts and zones: Configure zones and categories,Save zone or category entry,Back-end,Administrator submits zone or category form,Administrator
Browse hyperlocal feed,Query filtered active posts,Back-end,User applies feed or map filters,Contributor
Browse hyperlocal feed: View guest zone summary,Fetch guest zone summary,Front-end (Web),Guest selects approximate zone pin,Guest
Publish item post,Create location-fuzzed post,Back-end,Contributor submits new post form,Contributor
Publish item post: Strip EXIF and fuzz location,Sanitize uploaded coordinates and image,Back-end,Post payload includes coordinates or photo,Contributor
Publish item post: Assign retention window,Compute and store post expiration,Back-end,Post type TTL rule applies on create,Contributor
Confirm or claim item,Load post confirmation and claim actions,Front-end (Android),Contributor opens active post detail,Contributor
Confirm or claim item: Confirm active sighting,Record still-there sighting confirmation,Back-end,Contributor taps Still There,Contributor
Confirm or claim item: Submit structured claim,Save ownership verification claim,Back-end,Contributor submits claim verification form,Contributor
Flag and moderate posts,Load flagged post review queue,Back-end,Moderator opens moderation queue,Moderator
Flag and moderate posts: Flag post,Record flag and auto-quarantine at three,Back-end,Contributor submits post flag,Contributor
Flag and moderate posts: Issue guideline strike,Apply moderator hit and increment strikes,Back-end,Moderator adjudicates flagged post,Moderator
Manage privacy and consent,Load compliance center and active posts,Front-end (Web),Contributor opens privacy compliance center,Contributor
Manage privacy and consent: Delete own active post,Remove contributor active post,Back-end,Contributor confirms self-service deletion,Contributor
Manage privacy and consent: Toggle data-resale consent,Update explicit data-resale consent flag,Back-end,Contributor changes consent toggle,Contributor
Manage institutional desks and reports,Load institutional management panel,Back-end,Administrator opens desk management panel,Administrator
Manage institutional desks and reports: Configure desk subscription and banners,Save desk subscription and sponsor banner,Back-end,Administrator saves desk or banner settings,Administrator
Manage institutional desks and reports: Generate thresholded analytics,Build k-anonymous zone analytics report,Back-end,Administrator requests periodic report,Administrator

## Movement List
Process,Functional Process,Movement,Data Group
Authenticate user,Verify Google Sign-In session,Entry,Google Accounts
Authenticate user,Verify Google Sign-In session,Read,Google Accounts
Authenticate user,Verify Google Sign-In session,Read,Users
Authenticate user,Verify Google Sign-In session,Write,Users
Authenticate user,Verify Google Sign-In session,Exit,Users
Authenticate user: Show authentication error,Return sign-in failure notice,Entry,Google Accounts
Authenticate user: Show authentication error,Return sign-in failure notice,Exit,Google Accounts
Manage accounts and zones,Load administration workspace,Entry,Users
Manage accounts and zones,Load administration workspace,Read,Users
Manage accounts and zones,Load administration workspace,Read,Campus Zones
Manage accounts and zones,Load administration workspace,Read,Item Categories
Manage accounts and zones,Load administration workspace,Exit,Users
Manage accounts and zones: Manage user roles,Update user role or restriction,Entry,Users
Manage accounts and zones: Manage user roles,Update user role or restriction,Write,Users
Manage accounts and zones: Manage user roles,Update user role or restriction,Exit,Users
Manage accounts and zones: Configure zones and categories,Save zone or category entry,Entry,Campus Zones
Manage accounts and zones: Configure zones and categories,Save zone or category entry,Write,Campus Zones
Manage accounts and zones: Configure zones and categories,Save zone or category entry,Write,Item Categories
Manage accounts and zones: Configure zones and categories,Save zone or category entry,Exit,Campus Zones
Browse hyperlocal feed,Query filtered active posts,Entry,Item Posts
Browse hyperlocal feed,Query filtered active posts,Read,Item Posts
Browse hyperlocal feed,Query filtered active posts,Read,Campus Zones
Browse hyperlocal feed,Query filtered active posts,Read,Item Categories
Browse hyperlocal feed,Query filtered active posts,Exit,Item Posts
Browse hyperlocal feed: View guest zone summary,Fetch guest zone summary,Entry,Campus Zones
Browse hyperlocal feed: View guest zone summary,Fetch guest zone summary,Read,Item Posts
Browse hyperlocal feed: View guest zone summary,Fetch guest zone summary,Read,Campus Zones
Browse hyperlocal feed: View guest zone summary,Fetch guest zone summary,Exit,Item Posts
Publish item post,Create location-fuzzed post,Entry,Item Posts
Publish item post,Create location-fuzzed post,Read,Users
Publish item post,Create location-fuzzed post,Write,Item Posts
Publish item post,Create location-fuzzed post,Exit,Item Posts
Publish item post: Strip EXIF and fuzz location,Sanitize uploaded coordinates and image,Entry,Item Posts
Publish item post: Strip EXIF and fuzz location,Sanitize uploaded coordinates and image,Read,Campus Zones
Publish item post: Strip EXIF and fuzz location,Sanitize uploaded coordinates and image,Write,Item Posts
Publish item post: Assign retention window,Compute and store post expiration,Entry,Item Posts
Publish item post: Assign retention window,Compute and store post expiration,Read,Item Categories
Publish item post: Assign retention window,Compute and store post expiration,Write,Item Posts
Confirm or claim item,Load post confirmation and claim actions,Entry,Item Posts
Confirm or claim item,Load post confirmation and claim actions,Read,Item Posts
Confirm or claim item,Load post confirmation and claim actions,Read,Sighting Confirmations
Confirm or claim item,Load post confirmation and claim actions,Read,Item Claims
Confirm or claim item,Load post confirmation and claim actions,Exit,Item Posts
Confirm or claim item: Confirm active sighting,Record still-there sighting confirmation,Entry,Sighting Confirmations
Confirm or claim item: Confirm active sighting,Record still-there sighting confirmation,Write,Sighting Confirmations
Confirm or claim item: Confirm active sighting,Record still-there sighting confirmation,Write,Item Posts
Confirm or claim item: Confirm active sighting,Record still-there sighting confirmation,Exit,Sighting Confirmations
Confirm or claim item: Submit structured claim,Save ownership verification claim,Entry,Item Claims
Confirm or claim item: Submit structured claim,Save ownership verification claim,Read,Item Posts
Confirm or claim item: Submit structured claim,Save ownership verification claim,Write,Item Claims
Confirm or claim item: Submit structured claim,Save ownership verification claim,Exit,Item Claims
Flag and moderate posts,Load flagged post review queue,Entry,Moderation Flags
Flag and moderate posts,Load flagged post review queue,Read,Moderation Flags
Flag and moderate posts,Load flagged post review queue,Read,Item Posts
Flag and moderate posts,Load flagged post review queue,Exit,Moderation Flags
Flag and moderate posts: Flag post,Record flag and auto-quarantine at three,Entry,Moderation Flags
Flag and moderate posts: Flag post,Record flag and auto-quarantine at three,Write,Moderation Flags
Flag and moderate posts: Flag post,Record flag and auto-quarantine at three,Write,Item Posts
Flag and moderate posts: Flag post,Record flag and auto-quarantine at three,Exit,Moderation Flags
Flag and moderate posts: Issue guideline strike,Apply moderator hit and increment strikes,Entry,Moderation Flags
Flag and moderate posts: Issue guideline strike,Apply moderator hit and increment strikes,Write,Moderation Flags
Flag and moderate posts: Issue guideline strike,Apply moderator hit and increment strikes,Write,Item Posts
Flag and moderate posts: Issue guideline strike,Apply moderator hit and increment strikes,Write,Users
Flag and moderate posts: Issue guideline strike,Apply moderator hit and increment strikes,Exit,Moderation Flags
Manage privacy and consent,Load compliance center and active posts,Entry,Users
Manage privacy and consent,Load compliance center and active posts,Read,Users
Manage privacy and consent,Load compliance center and active posts,Read,Item Posts
Manage privacy and consent,Load compliance center and active posts,Exit,Item Posts
Manage privacy and consent: Delete own active post,Remove contributor active post,Entry,Item Posts
Manage privacy and consent: Delete own active post,Remove contributor active post,Read,Item Posts
Manage privacy and consent: Delete own active post,Remove contributor active post,Write,Item Posts
Manage privacy and consent: Delete own active post,Remove contributor active post,Exit,Item Posts
Manage privacy and consent: Toggle data-resale consent,Update explicit data-resale consent flag,Entry,Users
Manage privacy and consent: Toggle data-resale consent,Update explicit data-resale consent flag,Write,Users
Manage privacy and consent: Toggle data-resale consent,Update explicit data-resale consent flag,Exit,Users
Manage institutional desks and reports,Load institutional management panel,Entry,Institutional Desks and Banners
Manage institutional desks and reports,Load institutional management panel,Read,Institutional Desks and Banners
Manage institutional desks and reports,Load institutional management panel,Exit,Institutional Desks and Banners
Manage institutional desks and reports: Configure desk subscription and banners,Save desk subscription and sponsor banner,Entry,Institutional Desks and Banners
Manage institutional desks and reports: Configure desk subscription and banners,Save desk subscription and sponsor banner,Write,Institutional Desks and Banners
Manage institutional desks and reports: Configure desk subscription and banners,Save desk subscription and sponsor banner,Exit,Institutional Desks and Banners
Manage institutional desks and reports: Generate thresholded analytics,Build k-anonymous zone analytics report,Entry,Campus Zones
Manage institutional desks and reports: Generate thresholded analytics,Build k-anonymous zone analytics report,Read,Item Posts
Manage institutional desks and reports: Generate thresholded analytics,Build k-anonymous zone analytics report,Read,Campus Zones
Manage institutional desks and reports: Generate thresholded analytics,Build k-anonymous zone analytics report,Read,Item Categories
Manage institutional desks and reports: Generate thresholded analytics,Build k-anonymous zone analytics report,Exit,Item Posts
```
