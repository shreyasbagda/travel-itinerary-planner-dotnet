# Verification of this update

## Passed

- MSBuild compiled the .NET Framework 4.8 solution.
- aspnet_compiler compiled all ASPX/Master markup with the updated assembly.
- 60 compiled C# checks passed for fixed totals, tier thresholds, all destination
  routes, one-day/no-final-night costs, invalid input, day limits, status
  boundaries, cancellation priority, legacy trips and a year boundary.
  See Tests/ItineraryTests.cs.
- All 8 original JPG files match the supplied ZIP byte for byte.
- All 15 PDF pages were rendered and visually inspected.

## Not verified in this environment

- SQL schema migration, fresh database setup, actual saved-plan round trip,
  session/ownership flows and cancellation through a running database.
- Full website execution under IIS Express. LocalDB registry access and
  IIS startup were unavailable in the restricted session.

These limitations do not represent a successful database integration test.

## Run locally after setup

1. Use CreateDatabase.bat, rebuild, and launch from Visual Studio.
2. Sign in. Generate Goa for three days, two travelers and a 20000 group budget.
3. Confirm Budget style, daily per-person costs 3000, 3000, 1500; total 15000.
4. Save and reopen from My Trips. Confirm every activity and cost persisted.
5. Try an empty, negative, non-number or over-precise budget and a past date.
6. Change destination/day count after generating; the fixed plan must regenerate.
7. Set budget to 24000: Standard total 22500. Set 30000: Comfort total 30000.
8. Lower budget to 10000: minimum 15000, shortfall 5000, saving disabled/rejected.
9. Cancel a future plan, refresh, and confirm Cancelled is retained.
10. Sign in as a second user. Another user's itinerary URL must redirect to My Trips.
11. Check existing old trips; they have no invented activities and count as one day.
12. Run setup again and verify existing records remain intact.
13. Confirm no Trip ID is displayed in My Trips or the saved-trip summary.

The included test program exercises dates without changing the computer clock.
