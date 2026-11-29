# Travel Planner for CIE-2

ASP.NET Web Forms, .NET Framework 4.8, C#, ADO.NET and SQL Server LocalDB.

## Start here

1. Extract the entire folder. Keep a backup of any newer live App_Data database.
2. Close the running site. Run TravelPlanner/Database/CreateDatabase.bat once.
   The new setup creates a missing database or upgrades this folder's database
   without dropping its existing rows. It adds ItineraryDays and PlannedBudget.
3. Open TravelPlanner.sln in Visual Studio, rebuild, then press Ctrl+F5.
4. Sample login: rahul.sharma@email.com / rahul123.

Use the ASP.NET and web development workload, .NET Framework 4.8 targeting pack
and SQL Server LocalDB. These are prerequisites, not installed by this project.

## Changes

- Fixed destination-specific morning/afternoon/evening places for 1-7 days.
- User-entered whole-group budget selects Budget, Standard or Comfort allowances.
- Automatic daily costs per person and estimated group total; no price inputs.
- Accommodation is charged for nights only, with no stay charge on the last day.
- C# validation rejects a budget below the minimum; transactional itinerary save.
- My Trips links to the saved plan and displays start/end dates.
- Trip ID is hidden from My Trips and the saved summary; database keys remain.
- Upcoming before start; Ongoing through the last day; Completed afterward.
- Cancelled stays cancelled. Cancellation is allowed only before the start date.
- Legacy trips without itinerary days count as one-day trips for status.
- Original images, navigation and unrelated pages retained.

Status is calculated when the page loads, using the server's local date. It does
not prove actual travel. The application saves plans, not tickets/hotel bookings.
Existing destination card prices remain reference estimates only.
The itinerary uses fixed project planning allowances, not live provider quotes.
Travel to and from the destination is excluded. See Docs/Cost-Estimates.md.

## Study and explain

Docs/Travel-Planner-Study-Guide.pdf is a 15-page guide for the entire website.
The HTML version includes a clickable contents sidebar. It explains controls,
HTML/CSS cards and Repeater, C# validation, status logic, schema, CRUD, OOP,
state, a demonstration and 20 viva questions.

CIE-2: connected layout 10 marks, database design 5, viva 5, from the supplied rubric.
Record actual team contributions and follow the faculty's report/presentation format.

## Verification

The solution and ASP.NET page markup compiled successfully. 60 pure C# checks
passed. SQL LocalDB and IIS could not run in the restricted build session, so
database integration must be checked locally. See Docs/Verification.md.

The original demo account system is unchanged and is not production security.
The database files are from the ZIP provided, not a later running project copy.
