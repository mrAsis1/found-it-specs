# Feasibility Analysis

TITLE: Development of a Web-based Crowdsourced Lost-and-Found and Hyperlocal Item Sighting Platform using React, TypeScript, and Supabase for Campus and Local Communities
TEAM: 404 Not Found

## Items

```csv
# Assumptions: Conservative tolerance (5% growth, 10% discount rate, PHP, Years 0-10, Default benchmark).
# Year 0 upfront investment is PHP 57,000; inflows exceed outflows in Years 1-3 (honoraria phase) before full salaries begin in Year 4.
# Under Default benchmark (100% founder salaries from Year 4), 10-year NPV is negative (-PHP 3,240,000+) because campus/LGU B2B adoption cannot offset PHP 1.44M/yr fixed payroll alone.
# Switching to Conventional Tech benchmark (gradual founder salary ramp) improves early cashflow, while Growth-Oriented (14% growth) or Accelerated Tech improves long-term payback only if institutional subscriptions scale nationally.
# Sensitivity: 25% slower adoption or 20% lower subscription prices delays Year 4+ break-even past Year 10; 1-year launch delay cuts Year 1-3 cumulative net cashflow by ~30%.
# The result depends most on institutional campus/LGU subscription adoption rate and keeping fixed founder payroll aligned with revenue.
Type,Category,Item,Description,Value per Year,From Year,Thru Year,Stable,Staff
Inflow,Core Inflows,Subscription revenue,"Campus and LGU desk subscriptions (pilot): 5 desks x PHP 1500 a month",90000,1,3,No,
Inflow,Core Inflows,Subscription revenue,"Campus and LGU desk subscriptions (scaled): 18 desks x PHP 1500 a month",324000,4,10,No,
Inflow,Core Inflows,Setup fees,"Campus and LGU zone onboarding and desk setup: 4 desks x PHP 8000",32000,1,10,No,
Inflow,Marketplace Inflows,Ad monetization,Non-intrusive local campus merchant banner sponsorship,36000,2,10,No,
Inflow,Enterprise Sales,White-labeling,"Multi-campus university or municipal licensing: 2 licenses x PHP 120000 a year",240000,5,10,No,
Outflow,Equipment and Machinery,ICT equipment,Team workstation upgrade and Android test device,45000,0,0,Yes,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses","DTI registration, barangay clearance, and mayor permit",8500,0,0,Yes,
Outflow,Intangible Assets,Computer software,Domain registration and Google Play developer account,3500,0,0,Yes,
Outflow,Communication Expenses,Internet subscription,Team fiber internet allocation for remote operations,18000,1,10,Yes,
Outflow,Operating Expenses,Advertising,Low-cost Facebook and campus community group campaigns,12000,1,10,No,
Outflow,Operating Expenses,Others,Supabase Pro and cloud API hosting beyond free tier,18000,2,10,No,
Outflow,Professional Services,Legal,"Data Privacy Act (RA 10173) compliance and accounting retainer",24000,1,10,Yes,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",Annual local business permit renewals and BIR filing fees,6500,1,10,Yes,
Outflow,Equipment and Machinery,ICT equipment,Scheduled hardware refresh cycle in Year 4,45000,4,4,Yes,
Outflow,Equipment and Machinery,ICT equipment,Scheduled hardware refresh cycle in Year 8,45000,8,8,Yes,
Outflow,Personnel Services,Honoraria,Proponents' MVP build and ops honoraria (Years 1-3),72000,1,3,Yes,
Outflow,Labor and Wages,Labor and wages,Full-time core team salaries from Year 4 onward,,4,10,Yes,Business Lead;Technical Lead
```
