# Final exam preparation
Travel Itinerary Planner | CE545 | TSEE, 50 marks | Prepared 29 November 2026

## Start with this explanation
Our website helps travelers choose a destination, organize fixed places for each day and estimate costs against a group budget. Users save their plan in My Trips. Status changes according to the planned dates. It does not reserve hotels or tickets.

## Match the marking scheme
| Requirement | Marks | What to demonstrate |
| --- | --- | --- |
| Layout implementation | 20 | Connected pages, shared navigation, destination cards and day cards. Compare with your submitted UI and explain the itinerary extension. |
| Database connectivity | 10 | Save a trip, reopen its days, update a profile and remove a favorite. Show the related SQL tables. |
| OOP and collections | 5 | Person is abstract; User inherits it and overrides GetDisplayName. Lists contain destination, booking and day objects. |
| State management | 5 | Session keeps the signed-in user. ViewState preserves controls on postback. SQL stores data permanently. |
| GitHub version control | 5 | Open the repository and show real commits and a changed-file diff. Explain commit versus push. |
| Voice-viva | 5 | Explain your own contribution, the budget formula, status rules and code you understand. |

## Keep these files ready in Visual Studio
| File | What to point out |
| --- | --- |
| Site.Master / TripPlanner.aspx | Shared layout, controls, HTML/CSS cards and Repeater. |
| TripPlanner.aspx.cs | ReadSettings, button events and Settings_Changed. |
| Code/Itinerary.cs | Fixed routes, cost rates, CreateQuote, Validate and GetStatus. |
| Code/ItineraryData.cs | Save: SQL transaction inserts one trip and all its days. |
| Code/Database.cs | SqlConnection, SqlCommand and parameters. |
| Code/Models.cs / Helper.cs | Person, User, override, List objects and Session. |

> Explain your own contribution and the real work of all three team members. Git tracking starts with the existing project snapshot on 29 November; it is not months of commit history.

# Your live demonstration
Allow about five minutes. Open the website and Visual Studio before the examiner arrives. Use a future date for the new trip.

## Follow this order
1. Open Home and About. Explain the purpose. Search for Goa and open its card. Its reference price is separate from the itinerary estimate.

2. Register a sample account or sign in. Show that My Trips requires login. Visit another page to explain that Session remembers the user.

3. Choose Goa, three days, two travelers and a total budget of Rs. 20,000. Generate the itinerary. Point out that daily places and costs are fixed.

4. Daily costs per person are Rs. 3,000, Rs. 3,000 and Rs. 1,500. The last day has no hotel night. Total = (3,000 + 3,000 + 1,500) x 2 = Rs. 15,000. Rs. 5,000 remains.

5. Change the budget to Rs. 24,000. Standard becomes affordable: total Rs. 22,500. Change it to Rs. 10,000: show the Rs. 5,000 shortfall and disabled Save. C# also rejects an unaffordable save.

6. Restore Rs. 20,000 and save. Open My Trips, then View Itinerary. Refresh or sign out and back in to show that SQL kept the plan and all three days.

7. Cancel a future plan and refresh. Explain cancellation is UPDATE, not DELETE. Show a profile update and add/remove a favorite to demonstrate other CRUD operations.

8. Open GitHub. Show the source, README, commits and the Home/About wording diff. Finish by opening one C# method you can explain clearly.

## Explain status without changing the computer clock
| Planned dates | Displayed status |
| --- | --- |
| Before the start date | Upcoming |
| Start date through the last day | Ongoing |
| After the final date | Completed |
| User cancelled before the start | Cancelled, regardless of later dates |

> Completed means the planned dates have passed. It does not verify a real visit. Costs are planning allowances, not live quotations. Travel to/from the destination is excluded.

## Before leaving for the exam
Bring your charger, source ZIP, database backup, report/presentation and repository link. Keep the correct solution ready. Run the website once after restarting it. Your Desktop database keeps your saved plans; a fresh clone creates sample data through CreateDatabase.bat.

# Short final-exam viva answers
Practise these in your own words. Point to the matching code when asked.

## Which .NET cards are used?
Cards are HTML div elements styled with CSS. ASP.NET Repeater repeats the template for each object. There is no asp:Card here.

## What are .aspx, .aspx.cs and Site.Master?
.aspx defines the page and controls. .aspx.cs contains C# events and logic. Site.Master defines the shared layout.

## Why C# validation and decimal?
The server checks dates, traveler/day limits and budget before saving. decimal handles money. TryParse rejects invalid input without a conversion crash.

## How do budget levels work?
C# selects Budget at 1x, Standard at 1.5x or Comfort at 2x the base costs when affordable. Extra money remains unused.

## What are Session, ViewState and IsPostBack?
Session remembers a user across pages. ViewState retains control state. IsPostBack identifies a form submission so initial loading does not reset input.

## Where are OOP and collections used?
User inherits from abstract Person and overrides GetDisplayName; Helper.SignIn calls it. Classes group data and private methods hide internal steps. List<ItineraryDay> holds the days.

## Why a separate day table?
One trip has many days. BookingId links them. One row per day avoids Day1, Day2 and Day3 columns. Unique BookingId + DayNumber prevents duplicate days.

## Why parameters and a transaction?
Parameters separate input from SQL commands. A transaction saves the trip and all days together; rollback prevents a partially saved plan.

## Where is CRUD? Can I edit a saved itinerary?
Create/read: save/view a trip. Update: profile or cancellation. Delete: remove a favorite. Editing/deleting saved itineraries is not implemented.

## What are commit, push and .gitignore?
Commit records a local version. Push uploads commits to GitHub. .gitignore excludes local databases and generated files; it does not remove already-tracked files.

## What limitations should I explain?
Plans do not book anything; costs are estimates; Completed follows dates. Demo passwords are plain text. Git history begins during final preparation.

