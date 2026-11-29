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

