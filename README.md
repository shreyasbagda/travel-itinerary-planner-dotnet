# Travel Itinerary Planner

CE545 final-exam project using ASP.NET Web Forms, .NET Framework 4.8, C#, ADO.NET and SQL Server LocalDB.

Choose a destination, travel date, 1-7 days, 1-6 travelers and a total group budget. The website generates fixed daily places and a Budget, Standard or Comfort estimate. Users can save the itinerary, reopen it from My Trips and cancel a future plan. It saves plans, not tickets or hotel reservations.

## Run in Visual Studio

1. Clone this repository or extract the complete source ZIP.
2. Use Visual Studio with **ASP.NET and web development**, the **.NET Framework 4.8 targeting pack** and **SQL Server LocalDB**.
3. Run `TravelPlanner/Database/CreateDatabase.bat`. It creates a missing database with sample data, or upgrades this copy without dropping existing rows.
4. Open `TravelPlanner.sln`, rebuild, then press **Ctrl+F5**.
5. Sample login: `rahul.sharma@email.com` / `rahul123`. These are fictitious demo credentials, not a real account.

The local `.mdf` and `.ldf` files are deliberately excluded from Git. Your existing Desktop database stays on your PC. Fresh clones use the SQL setup scripts.

## Quick demonstration

- Goa, 3 days, 2 travelers, a future date, group budget Rs. 20,000.
- Fixed daily estimates per person: Rs. 3,000 + 3,000 + 1,500.
- Total: Rs. 15,000. Remaining: Rs. 5,000. The final day has no overnight stay charge.
- Budget Rs. 24,000 selects Standard, total Rs. 22,500. Budget Rs. 10,000 shows a Rs. 5,000 shortfall and prevents saving.
- Save, reopen in My Trips, then cancel a future plan. Refresh to demonstrate persistence.

Status follows the server's local date: Upcoming before the start, Ongoing through the final day, Completed afterward. Cancelled takes priority. Completed does not prove actual travel. Rates are project planning allowances; travel to/from the destination is excluded.

## Files to explain in the viva

| Topic | File |
| --- | --- |
| Shared layout | `TravelPlanner/Site.Master` |
| Form events, input validation | `TravelPlanner/TripPlanner.aspx.cs` |
| Fixed routes, prices and status | `TravelPlanner/Code/Itinerary.cs` |
| SQL transaction: save trip + days | `TravelPlanner/Code/ItineraryData.cs` |
| Connection and SQL parameters | `TravelPlanner/Code/Database.cs` |
| Session login state | `TravelPlanner/Code/Helper.cs` |
| Inheritance and overridden method | `TravelPlanner/Code/Models.cs` |

Cards are HTML/CSS. `asp:Repeater` repeats their markup; there is no `asp:Card` in this project. Collections use `List<T>`. `User` inherits from abstract `Person` and overrides `GetDisplayName`.

## Exam notes and verification

- **Start with `Docs/NET-Final-Viva-Guide.pdf`: six pages, 41 simple questions covering .NET theory and this website.** Its HTML version opens offline and has topic search.
- `Docs/Travel-Planner-Final-Exam-Guide.pdf`: rubric map, live demonstration and short viva answers.
- `Docs/GitHub-Quick-Guide.md`: how to show commits and explain version control.
- `Docs/Travel-Planner-Simple-Viva.pdf`: earlier two-page question sheet; the same website concepts still apply.
- `Docs/Verification.md`: current final verification. The older CIE-2 study guide records the earlier implementation stage.

On 29 November 2026 the solution built, 60 C# checks passed, and 34 HTTP flow checks passed against a separate SQL LocalDB database under IIS Express. A further check confirmed that the saved itinerary and cancellation survived an IIS restart and fresh login. See the verification report for scope and limits.

## Version history and limits

The project owner dates the original version to **8 October 2026**. Its original source files are preserved on [`original-snapshot-2026-10-08`](https://github.com/shreyasbagda/travel-itinerary-planner-dotnet/tree/original-snapshot-2026-10-08) and linked into the current history. That snapshot uses the owner-reported date as its author date; midnight is a date-only placeholder because no time was supplied. Its committer date records the actual import on **29 November 2026**.

Git tracking and GitHub uploading began during final preparation on 29 November. The later commits retain their actual dates. The October snapshot documents an earlier source version; it does not claim GitHub activity or continuous version tracking during October. See `Docs/GitHub-Quick-Guide.md` for the timeline.

This is a local academic demo. Existing demo passwords are stored in plain text; use only sample data and do not deploy this account system publicly. Saved itineraries cannot yet be edited/deleted. CRUD is demonstrated across the website by trip creation/reading, profile/cancellation updates and favorite deletion. Keep a backup before future changes.
