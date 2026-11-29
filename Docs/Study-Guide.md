# Travel Planner study guide
Travel itinerary planner | CE545 | CIE-2 | Academic year 2026-27

This guide explains the entire website, with special detail on the itinerary and status changes. Study it alongside the source, then practise the demo and viva answers.

## Explain the purpose in 30 seconds
> Our website helps a traveler choose a destination, organize activities for each day, estimate the group cost and compare it with a personal budget. The user saves the itinerary and reviews it in My Trips. Trip status follows the planned start and end dates.

| Before | Now |
| --- | --- |
| A fixed price multiplied by travelers. | An entered group budget selects fixed destination-specific costs. |
| Only a date and traveler count. | One to seven days with fixed morning, afternoon and evening places. |
| Status from sample data. | Upcoming, Ongoing and Completed calculated from dates; cancellation stays saved. |
| Claimed booking and email confirmation. | An accurate saved-itinerary page showing dates, activities and estimates. |

The original navigation, other pages, images and visual style are retained. Destination cards still show reference budgets. Those prices do not determine the new itinerary total.

## Technology
ASP.NET Web Forms on .NET Framework 4.8, C#, HTML, custom CSS, ADO.NET and SQL Server LocalDB. The project saves plans; it does not reserve hotels, take payments or send emails.

## How to study
Read the page map and controls first, then the itinerary flow, validation and status rules. Finish with the database, C# concepts, demo and viva. The ZIP contains the complete source and original images.

# What CIE-2 requires
Focus on connected layouts, database design and your understanding.

| Parameter | Marks | Evidence to show |
| --- | --- | --- |
| Layout Creation | 10 | Shared master page, connected navigation, arranged forms and consistent day cards. |
| Database Design | 5 | Tables, keys, relationships, normalization reasoning and CRUD planning. |
| Voice-Viva | 5 | Explain the purpose, controls, calculation, validation, data design and your contribution. |

The supplied rubric describes excellent layouts as connected and properly arranged, and excellent database design as normalized with complete CRUD planning. Actual marks depend on faculty assessment.

## Prepare the evidence
Demonstrate Home -> Destinations -> Trip Planner -> Saved Trip -> My Trips. Show the relationships, a validation error and the status method. Explain why days are separate rows instead of Day1, Day2 and Day3 column groups.

## Earlier UI and teamwork
The course requires the final project to match the earlier submitted UI. This update preserves the design language but adds itinerary controls. Include the additions in your UI documentation and explain the extension to faculty.

The instructions require three students per group, a stated work distribution for each module, progress discussions every 15 days, and a report/presentation in the faculty format. Record actual contributions. A possible split is layout/navigation, itinerary/validation, and database/testing; assign names according to work performed.

> TSEE separately assesses implementation, connectivity, OOP and collections, state management, GitHub version control and viva. Do not confuse those marks with CIE-2.

Source: the assessment text you supplied from https://lms.rku.ac.in/courses/2630/pages/assessment-scheme-and-rubrics. Its isolated React reference is inconsistent with the .NET course title; this existing project remains ASP.NET Web Forms.

# Every page and its job
Twelve ASPX pages share navigation and footer through Site.Master.

| Page | What happens here |
| --- | --- |
| Default.aspx | Home search and destination cards. C# binds objects to rptDestinations. |
| Destinations.aspx | Search and category filters. Query strings retain the selected search/category. |
| DestinationDetails.aspx | A destination, its picture, reference budget and reviews. Buttons lead to planning and favorites. |
| TripPlanner.aspx | Enter details, generate fixed places and costs, review the automatic estimate and save. |
| BookingConfirmation.aspx | The existing filename now opens a saved itinerary with dates, activities, budget and status. |
| MyTrips.aspx | Lists the current user's plans and date ranges. Opens itineraries and cancels upcoming trips. |
| Favorites.aspx | Repeats saved destination cards. Remove deletes the favorite relationship. |
| Login.aspx | Checks credentials in Users and stores user information in Session. |
| Register.aspx | Checks required values, email shape, password length/match and duplicate email; creates a user. |
| Profile.aspx | Shows and edits name, email, phone and city through view/edit panels. |
| About.aspx | Static information page. |
| Contact.aspx | Checks form input and saves a contact message. |

> Main route: Home -> Destinations -> Destination Details -> Trip Planner -> Saved Trip -> My Trips -> View Itinerary. Private features require login.

Site.Master defines the common shell once. Each ASPX page puts its content into MainContent. Changing the navbar in the master affects every page using it.

# Files and ASP.NET controls
Markup describes the interface; C# handles events and data.

| File or folder | Purpose |
| --- | --- |
| .aspx / .aspx.cs | Page markup / C# code-behind with events and validation. |
| .aspx.designer.cs | Declares controls so the partial page class can access them. |
| Code/Models.cs | Person, User, Destination, Booking and Review classes. |
| Code/Itinerary.cs | Day/plan/quote models, fixed routes and rates, budget selection, validation and status. |
| Code/ItineraryData.cs | Reads a saved plan; saves a trip with all its days. |
| TravelData.cs / Database.cs | Existing data operations / reusable ADO.NET helpers. |
| Web.config | Framework settings and database connection string. |
| Content/site.css / Images | Custom appearance and original pictures. |

## Controls you can point to
| Control | Example and purpose |
| --- | --- |
| TextBox | txtTravelDate and txtBudget accept input. Activities and daily costs have no input controls. |
| DropDownList | ddlDestination, ddlDays and ddlTravelers offer choices. |
| Button / LinkButton | Generate and Save submit a postback. Cancel is a LinkButton inside a row. |
| Repeater | rptDestinations repeats places; rptDays repeats itinerary cards. |
| Label / Literal | Labels show errors/status. Literals display summaries; Mode="Encode" treats values as text. |
| Panel / Image | Panel groups controls and can be hidden; Image displays a picture. |
| Content / ContentPlaceHolder | Put individual page content into the shared master layout. |
| PlaceHolder | Site.Master switches between guest and signed-in controls. |

# Which cards are used
Cards are HTML and CSS; the ASP.NET Repeater supplies repeated data.

> There is no built-in asp:Card in this project. A card is a div with a CSS class such as card. An asp:Repeater copies its ItemTemplate once for every object in its data source.

| Where | How the card is made |
| --- | --- |
| Home and Destinations | rptDestinations + ItemTemplate + div.card; image, name, rating, location and reference price. |
| Favorites | rptFavorites repeats cards and adds a Remove LinkButton. |
| Trip Planner | A normal div.card holds the form. rptDays makes fixed day cards with automatic costs. |
| Saved itinerary | rptDays makes read-only cards. Encoded binding protects displayed activity text. |
| Contact and reviews | div.card groups form/review content. The wrapper is not a server data control. |

~~~code
<asp:Repeater ID="rptDays" runat="server">
  <ItemTemplate>
    <div class="card">Day <%# Eval("DayNumber") %></div>
  </ItemTemplate>
</asp:Repeater>

rptDays.DataSource = days;
rptDays.DataBind();
~~~

DataSource is the list to display. DataBind makes the control use it. Eval reads a property of the current object. ItemTemplate defines repeated markup. CSS adds border, spacing, padding and rounded corners.

Site.Master loads Bootstrap Icons. Card styling comes from site.css; an icon library does not make these Bootstrap card components.

## A short viva answer
We use HTML div cards styled with CSS. ASP.NET Repeater displays repeated data. C# binds a List of objects to the Repeater. Fixed values use HTML-encoded binding. The card is the appearance; the Repeater is the server control.

# How an itinerary is created
Follow this sequence in TripPlanner.aspx.cs and Code/Itinerary.cs.

| Step | Method and result |
| --- | --- |
| Enter details | Choose destination, date, travelers, days and a total group budget. |
| Generate | ReadSettings validates inputs. CreateQuote loads the city's fixed route and base cost allowances. |
| Select level | Pick the highest affordable level: Budget at 1x, Standard at 1.5x, Comfort at 2x. |
| Show days | Repeater displays fixed places and read-only cost breakdowns. The user cannot type daily costs or activities. |
| Refresh | After generation, changing a setting triggers Settings_Changed and recalculates the plan. |
| Save | C# rebuilds the quote; the data method rebuilds it again before saving. No browser-supplied daily prices are accepted. |

## How the costs work
Each city has four base allowances: stay per night, food per day, local travel per day and sightseeing per day. Stay is charged for days minus one nights. A one-day trip has no stay charge.

~~~code
minimum = ((days - 1) * stayRate
          + days * (foodRate + travelRate + sightsRate))
          * travelers;

if (budget >= minimum * 2) level = Comfort;
else if (budget >= minimum * 1.5m) level = Standard;
else level = Budget;
~~~

These are abbreviated formulas; the actual source uses a decimal multiplier and returns an ItineraryQuote. Daily components are multiplied by that level; the group total is the sum of daily per-person costs times travelers.

## Worked example
Goa base allowances are stay 1500, food 600, local travel 600 and sightseeing 300. A three-day trip costs 3000, 3000 and 1500 per person. For two travelers, minimum total is 15000.

A budget of 20000 selects Budget: total 15000, remaining 5000. A budget of 24000 selects Standard: total 22500. A budget of 30000 selects Comfort: total 30000. Extra budget beyond that remains unspent.

> Below the minimum, show the real shortfall and disable Save. Do not lower fixed rates artificially to match any number. Places stay fixed across budget levels. Costs exclude travel to the destination and optional extras; they are planning allowances, not ticket or hotel quotations.

# Validation in C#
The user enters only trip settings. Places and costs are controlled by the server.

| Input or rule | Server check |
| --- | --- |
| User and destination | Signed-in user and a supported destination present in the database. |
| Start date | Valid yyyy-MM-dd date from today to one year from today. |
| Travelers and days | 1-6 travelers and 1-7 days. |
| Group budget | Positive, at most Rs. 1,00,00,000, at most two decimals. |
| Affordability | Budget must cover the minimum fixed estimate before saving. |
| Fixed values | Places and daily costs are regenerated from trusted C# presets. There are no editable day inputs or posted price fields. |
| Generated plan | Day numbering, activity text lengths and daily cost ranges are checked before SQL insertion. |
| Cancellation | Only the owner's non-cancelled trip with a future start date. |

~~~code
decimal budget;
if (!decimal.TryParse(txtBudget.Text.Trim(),
    NumberStyles.AllowDecimalPoint,
    CultureInfo.InvariantCulture, out budget))
{
    // Show an error and stop processing.
    return;
}
~~~

TryParse returns false for invalid text rather than crashing. Trim removes edge spaces. Return stops processing. Decimal suits money calculations; use a dot for decimals and no commas.

ReadSettings checks the header. CreateQuote rejects unsupported destinations and invalid numeric settings. Itinerary.Validate checks the finished plan and affordability. ItineraryData.Save recreates the fixed plan before storing it.

> Disabling Save in the UI helps the user, but C# also rejects an unaffordable save. Removing editable controls alone is not enough; server regeneration prevents a forged request from choosing its own price.

# Why a trip becomes Completed
Displayed status follows planned dates instead of a sample label.

~~~code
endDate = startDate.AddDays(Math.Max(1, dayCount) - 1);

if (storedStatus == "Cancelled") return "Cancelled";
if (today < startDate) return "Upcoming";
if (today <= endDate) return "Ongoing";
return "Completed";
~~~

The actual method is Itinerary.GetStatus. It compares date-only values, so the trip does not complete halfway through its last day. DateTime.Today uses the application server's local date.

| Starts 14 Oct 2026 and lasts three days | Status |
| --- | --- |
| 13 Oct or earlier | Upcoming |
| 14 Oct through 16 Oct, both included | Ongoing |
| 17 Oct onward | Completed |
| Cancelled before it starts | Cancelled, even after 16 Oct |

## Where the rule runs
TravelData counts the ItineraryDays rows. ToBookingList calls GetStatus with the start date, day count, stored status and today. My Trips and the saved page both use this Booking model.

It runs when the page loads. There is no timer or scheduled job. Refresh a page left open overnight. Cancel updates StatusId to 3 in SQL; the other displayed states are derived.

## Older trips
They have no day rows. Math.Max(1, dayCount) treats them as one day. A stale Completed/Upcoming sample label cannot override the date rule. Cancelled records an explicit action and takes priority.

> Say to ma'am: Completed means the planned end date has passed. The application does not verify that the person actually traveled. A future version could ask the user to confirm the actual visit.

The Cancel button is shown only for Upcoming trips. The SQL UPDATE also checks UserId and TravelDate > today, so a stale page cannot cancel a started trip.

# Tables and relationships
A child table and an optional group-budget column extend the database.

| Table | Key and role |
| --- | --- |
| Users | PK UserId; unique Email. Stores accounts. |
| Categories | PK CategoryId. Destination types. |
| Destinations | PK DestinationId; FK CategoryId. Place details, image and reference budget. |
| BookingStatus | PK StatusId. Existing Upcoming, Completed and Cancelled; Ongoing is derived for display. |
| Bookings | PK BookingId; unique BookingCode; FKs UserId, DestinationId, StatusId. Date, travelers, estimate and nullable PlannedBudget. |
| ItineraryDays | PK ItineraryDayId; FK BookingId. DayNumber, three activities and EstimatedCost. Unique BookingId + DayNumber. |
| Favorites | PK FavoriteId; FKs UserId and DestinationId. Saved-destination links. |
| Reviews | PK ReviewId; FKs UserId and DestinationId. Rating and comment. |
| ContactMessages | PK MessageId. Contact name, email and message. |

~~~code
Users         1 --- many Bookings
Destinations  1 --- many Bookings
Bookings      1 --- many ItineraryDays
Categories    1 --- many Destinations
BookingStatus 1 --- many Bookings
Users <--- Favorites ---> Destinations
Users <---- Reviews ----> Destinations
~~~

A primary key identifies a row. A foreign key points to a valid parent. Favorites and Reviews connect users with destinations. Each trip has ordered child-day rows.

Old PlannedBudget values stay NULL because no personal budget was collected. The upgrade does not invent old activities. Trip IDs are no longer shown on pages, but internal keys/codes still connect and retrieve records. BookingCode is widened to 40 characters to hold a temporary unique token during saving.

# Normalization and CRUD
Explain the dependencies; an identity column alone does not prove normalization.

Each day is a row, avoiding Day1, Day2 and Day3 column groups. Activities describe that day; shared trip details stay in Bookings. Category and stored status names belong in lookup tables.

1NF concerns individual values and no repeating groups. 2NF requires non-key fields to depend on the entire candidate key. The alternative key of ItineraryDays is BookingId + DayNumber; activities belong to the complete pair. 3NF avoids non-key fields depending on other non-key fields.

> Be precise: TotalAmount is a stored summary snapshot derived from daily costs and travelers. Destinations retains an older Rating column, while displayed ratings come from Reviews. These are redundancies; do not claim the whole inherited schema is perfectly normalized without qualification.

| Operation | Implemented example | SQL |
| --- | --- | --- |
| Create | Register; save a trip and days; save a message. | INSERT |
| Read | Search destinations; load My Trips, itinerary or profile. | SELECT |
| Update | Edit profile; update a review; cancel an upcoming trip. | UPDATE |
| Delete | Remove the user/destination link from Favorites. | DELETE |

## Itinerary CRUD scope
Creation and reading are implemented. Cancellation updates the parent. Editing/deleting saved itineraries is not implemented. A future edit would validate ownership, update days and recalculate in a transaction. A future delete would remove children before the parent because of the foreign key.

Cancel is not delete: the trip remains in history with StatusId 3. Removing a favorite deletes its link, not the destination.

SQL checks enforce day/cost ranges, non-empty activities and one day number per trip. C# checks cross-row rules such as consecutive days.

# Saving and C# concepts
Page event -> validation -> data method -> SQL -> stored rows.

## One save is one transaction
ItineraryData.Save inserts a booking with a unique token, reads SCOPE_IDENTITY(), sets a TP-year-number code, then inserts every day. Commit saves everything. Rollback undoes it if an operation fails. The suffix comes from BookingId, not a row count.

| Data component | Role |
| --- | --- |
| Web.config | Connection string; DataDirectory resolves to App_Data. |
| SqlConnection / SqlCommand | Connect to SQL Server and execute queries. |
| SqlParameter | Sends values separately using names such as @User and @Date. |
| SqlDataAdapter / DataTable | Fills read results; TravelData converts rows to model objects. |
| using | Disposes connections, commands and transactions. |

Parameters stop input from becoming SQL syntax. Ownership checks use the signed-in UserId. ItineraryData.Save receives a day count, not edited day objects. It regenerates fixed places and prices, then validates and saves. The total is never accepted from a browser label.

## C# examples
| Concept | Actual example |
| --- | --- |
| Class / collection | ItineraryDay models a day; List<ItineraryDay> stores the days. |
| Loops and conditions | foreach totals and inserts; switch chooses fixed places and rates; if validates and determines status. |
| Inheritance / abstraction | User inherits from abstract Person in Models.cs. |
| Polymorphism | User overrides virtual GetDisplayName; Helper.SignIn calls it. |
| Encapsulation | Models group data; private helpers hide processing. Public setters do not enforce all rules themselves. |
| Partial class | Code-behind and designer declarations combine into one page class. |

# Postback and demonstration
Understand automatic recalculation, then practise the complete flow.

A button posts the form to the server. ASP.NET recreates controls, restores state and posted values, runs Page_Load and the event handler, then renders HTML. IsPostBack identifies a form submission.

The trip selectors and date/budget inputs use AutoPostBack. After a plan has been generated, Settings_Changed rebuilds it when an input changes. Rebinding fixed day cards is safe because there is no editable activity or cost text to preserve.

| State | Use |
| --- | --- |
| Session | UserId and display name across pages. |
| ViewState | Built-in control state retains selected values and panel visibility. ViewStateUserKey binds the page to Session.SessionID. |
| Query string | Internal destination ID or trip code. The server still checks ownership. |
| SQL Server | Persists saved activities and total costs. Existing saved trips keep their original values. |

## Demo script
1. Search Goa, open its card and explain that its old reference price is separate from the itinerary estimate.

2. Choose three days, two travelers, a valid future date and a budget of 20000. Generate: fixed places, daily costs 3000, 3000 and 1500; total 15000.

3. Point to the fixed cost breakdowns. The last day has zero stay cost because the trip has two nights.

4. Change budget to 24000. The automatic Standard estimate becomes 22500. Change it to 10000: minimum is still 15000, the shortfall is 5000 and Save is disabled.

5. Restore 20000, save and reopen from My Trips. Point out that neither page shows Trip ID. Its internal key still links the database records.

6. Cancel an upcoming trip. Explain the unchanged date-based completion logic and UPDATE versus DELETE.

> Also test one-day trips, all seven days, a past date, an invalid budget and another user's saved-trip URL. Do not change the computer clock merely to demonstrate Completed.

# Viva practice about the website
Practise these short answers in your own words.

## 1  What problem does this solve
It creates a fixed day-by-day route with an automatic group estimate that can be compared with the user's budget.

## 2  Which .NET card did you use
There is no asp:Card. div.card supplies appearance; Repeater repeats fixed day objects using ItemTemplate.

## 3  Can users edit the places or daily cost
No. The route and cost allowances are fixed in C#. Only destination, date, days, travelers and budget are entered.

## 4  What determines the estimate
Destination-specific stay, food, local travel and sightseeing allowances. The budget chooses Budget, Standard or Comfort using multipliers 1, 1.5 or 2.

## 5  Why does the last day cost less
There is no overnight stay after the final day. Three days have two nights; a one-day trip has none.

## 6  Why not divide the budget equally between days
That would spend the whole budget without estimating costs. We calculate a fixed minimum, select an affordable level and show money left over.

## 7  What if the budget is too low
Show the minimum and shortfall. Disable Save and reject the save in C#. The user can increase budget, reduce days or choose fewer travelers.

## 8  Are these live hotel and ticket prices
No. They are explicit planning allowances. Seasons, accommodation, optional activities and real ticket prices can change actual spending.

## 9  Why was Trip ID removed
It was removed from My Trips and the saved summary to simplify the pages. Internal database keys and URL lookup codes remain necessary.

## 10  What makes a trip Completed
Its planned end date has passed. The last day stays Ongoing. This is schedule-based and does not prove the traveler actually visited.

# Viva practice about the code
Keep the relevant source method open while explaining it.

## 11  Why does Cancelled take priority
GetStatus checks it first and returns. Only other trips go through date comparisons.

## 12  How are old trips handled
They have no day rows, so Math.Max treats them as one day. The saved page explains the missing plan/budget.

## 13  Why a separate day table
One trip has many days. Child rows avoid repeated columns and duplicate trip details.

## 14  What stops duplicate days
A UNIQUE constraint on BookingId and DayNumber. C# also checks sequence before saving.

## 15  Why a transaction
It saves the trip and all days together. Rollback prevents a partial plan if a step fails.

## 16  Cancel versus delete
Cancel updates status and keeps history. Delete removes a row; Favorites demonstrates DELETE.

## 17  What is IsPostBack for
It separates first requests from submissions so controls are not unnecessarily reset while handling input.

## 18  Session versus ViewState
Session identifies a user across pages. ViewState keeps current-page state, including control values and panel visibility.

## 19  DataBind and Eval
DataBind applies a DataSource. Eval reads a property from the current template item.

## 20  Where is polymorphism
User inherits from Person and overrides GetDisplayName. Helper.SignIn calls it for the display name.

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
