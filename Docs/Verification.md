# Final verification - 29 November 2026

Tests ran on a separate copy under IIS Express at localhost:44308 with a fresh SQL Server LocalDB database. The user's Desktop database and site at port 44301 were not used for test writes.

## Passed

- MSBuild compiled the .NET Framework 4.8 solution.
- 60 compiled C# checks passed for rates, budget thresholds, routes, invalid values and status boundaries. See `Tests/ItineraryTests.cs`.
- Fresh setup created the database from the checked-in SQL scripts.
- 34 HTTP flow checks passed against actual ASP.NET pages and SQL. See `Tests/Final-Website-Checks.json`.
- A separate check verified that a saved three-day itinerary and its cancellation survived an IIS restart and fresh login.
- Re-running setup on the existing test database succeeded; saved data was checked again afterward.

The 34 flow checks cover Home/About wording, guest redirection, registration, session login, search, details, favorites insertion/deletion, profile update/reload, fixed days, total/last-night costs, Standard selection, insufficient/negative budget, past date, saved day rows, hidden Trip ID, My Trips, ownership checks, new-session persistence, cancellation, contact validation/save and logout.

## Scope and limits

This is not a full security, browser-compatibility or concurrency audit. Inherited authentication stores plain-text demo passwords and uses basic email validation. Saved-itinerary editing/deletion is not implemented. Actual travel and live provider prices are not verified.

The October CIE-2 study guide records the earlier stage, when runtime access was unavailable. This final report supersedes that runtime-testing limitation.

## Rehearse before the exam

Use sample data and a future date. Goa, three days, two travelers, Rs. 20,000 budget gives Rs. 15,000 total. Rs. 24,000 selects Standard at Rs. 22,500. Rs. 10,000 shows a Rs. 5,000 shortfall. Save, reopen, sign out/in, cancel a future trip, update a profile and add/remove a favorite.
