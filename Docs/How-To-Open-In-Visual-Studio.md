# Run and check the submission
Run the database upgrade once before starting the updated site.

## Open it locally
1. Extract TravelPlanner-CIE2-Updated.zip and open TravelPlanner.sln in Visual Studio. Use ASP.NET/web development support, .NET Framework 4.8 targeting pack and SQL Server LocalDB.

2. Close the running copy of this extracted site. Run TravelPlanner/Database/CreateDatabase.bat. The replacement setup creates a database if absent or upgrades this App_Data database without dropping rows.

3. Rebuild and press Ctrl+F5. Set TravelPlanner as startup project if needed. Refresh cached styles; the stylesheet version was also increased.

4. Original sample accounts: rahul.sharma@email.com / rahul123, or priya.patel@email.com / priya123.

> The ZIP contains database files from your supplied archive. If the live project has newer bookings, retain and back up its App_Data before applying updated source. Upgrade that copy instead of overwriting newer data with the archive database.

## Verification
MSBuild built the solution; the ASP.NET compiler compiled every page. A C# program passed 60 checks covering status boundaries, cancellation, legacy trips, year changes, fixed routes, cost breakdowns, budget thresholds, totals and invalid input.

Full database save/read and IIS execution could not be verified in this restricted session: LocalDB registry access and IIS startup were unavailable. Complete the local demo checks after setup. Docs/Verification.md records the distinction.

## Limits to explain honestly
The original account system includes plain-text demo passwords and basic email checks. This is an academic implementation. Costs are fixed planning allowances selected by budget level; they are not live quotations. Opening schedules are not verified live. Saved-itinerary editing, payment and email delivery are outside this update.

Use the data-design and viva notes for revision. Record actual contributions and prepare reports/presentations in the faculty format.
