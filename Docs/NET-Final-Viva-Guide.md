# .NET viva companion
CE545 | .NET Framework 4.8 | Travel Itinerary Planner | 29 November 2026

## .NET essentials
Start here. Give a short definition, then one example.

**Your opening answer**
Our Travel Itinerary Planner helps users choose a destination, arrange fixed places for each day and estimate costs within a group budget. It saves travel plans; it does not book hotels or tickets.

### 1. What is .NET Framework?
It is a Microsoft platform for building and running applications on Windows. Its main parts are the Common Language Runtime (CLR) and a reusable class library. Our project targets .NET Framework 4.8.

### 2. How are C#, .NET Framework and ASP.NET different?
C# is the programming language. .NET Framework supplies the runtime and libraries. ASP.NET is the web technology we use to build this website.

### 3. What does the CLR do?
The CLR runs managed code and provides services such as memory management, type checking and exception handling. Managed code means code executed under the runtime.

### 4. How does C# code run? What is JIT?
The C# compiler produces Intermediate Language (IL) and metadata in an assembly. At runtime, the Just-In-Time compiler converts IL into machine code for execution.

### 5. What are an assembly and a namespace?
An assembly is a compiled unit, usually a .dll or .exe, containing code and metadata. A namespace groups related type names. Our namespace is TravelPlanner; the build produces TravelPlanner.dll.

### 6. What is garbage collection?
Garbage collection automatically reclaims managed memory occupied by unreachable objects. It does not replace closing database connections; a using block disposes those resources promptly.

### 7. What are CTS and CLS?
The Common Type System defines how .NET types behave. The Common Language Specification is a set of rules that helps code written in different .NET languages work together.

**Know your project version**
This is ASP.NET Web Forms on .NET Framework 4.8. Modern .NET and ASP.NET Core are different platforms; this project is not an ASP.NET Core application.

References: [Microsoft: .NET Framework](https://learn.microsoft.com/en-us/dotnet/framework/get-started/overview); [Garbage collection](https://learn.microsoft.com/en-us/dotnet/standard/garbage-collection/fundamentals)

## C# and OOP
Learn the meaning first; connect it to Models.cs and Itinerary.cs.

### 8. What are a class, an object and a constructor?
A class defines data and behaviour. An object is an instance of that class. A constructor runs when an object is created. Example: User is a class and new User() creates an object.

### 9. What are the four OOP principles?
Encapsulation groups data and controls access. Abstraction exposes essential operations while hiding details. Inheritance reuses a base class. Polymorphism allows the same operation to behave differently for different object types.

### 10. Where does our project use OOP?
User inherits from abstract Person and overrides GetDisplayName(). Helper.SignIn calls this method. Itinerary hides route and rate lookups in private methods. Classes and properties group related data.

### 11. What is overloading versus overriding?
Overloading uses the same method name with different parameter lists. Overriding gives a derived implementation of an inherited virtual or abstract method. User.GetDisplayName() is overriding; its result shows the first name.

### 12. What is an abstract class versus an interface?
An abstract class cannot be created directly and can provide shared data and code. An interface defines a contract for implementing types. A C# class has one direct base class but may implement multiple interfaces. Our example uses an abstract class.

### 13. What do public, private, protected and static mean?
public allows access wherever the type is accessible; private limits access to the containing type; protected also permits derived classes. static belongs to the type, so we call Itinerary.CreateQuote without creating an Itinerary object.

### 14. What are value and reference types? Why decimal for money?
Value-type assignment copies the value: int, decimal and DateTime are examples. Reference-type assignment copies a reference to an object: User and List are examples. decimal suits decimal amounts such as rupees; string is an immutable reference type.

### 15. What are collections, generics and exception handling?
List<ItineraryDay> is a resizable, strongly typed collection of day objects. The type inside < > is a generic argument. try/catch handles exceptions; finally performs cleanup. Our save method rolls back a failed transaction and rethrows the error.

**A useful code example**
Person person = new User { FullName = "Rahul Sharma" };
person.GetDisplayName() returns "Rahul" because the User override runs.

References: [Microsoft: C# OOP](https://learn.microsoft.com/en-us/dotnet/csharp/fundamentals/object-oriented/); [Inheritance](https://learn.microsoft.com/en-us/dotnet/csharp/fundamentals/object-oriented/inheritance); [Value types](https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/builtin-types/value-types)

## ASP.NET Web Forms
Explain what happens when a user opens a page or clicks a button.

### 16. What is ASP.NET Web Forms?
It is a server-side web framework using pages, server controls and events. C# handles events on the server, and the browser receives the resulting HTML.

### 17. What are .aspx, code-behind and a Master Page?
.aspx defines markup and controls; .aspx.cs contains C# page logic. .designer.cs declares generated control fields. Site.Master supplies the shared navigation, footer and content area.

### 18. What is the page life cycle?
A simplified order is Init, restore state and posted values, Load, control events, PreRender, save state, Render, then Unload. Page_Load prepares a page; button-click handlers run afterward.

### 19. What are postback, IsPostBack and AutoPostBack?
Postback submits a page back to the server. IsPostBack tells whether this is a postback. We use !IsPostBack for first-load setup. AutoPostBack submits a changed setting so a visible itinerary can refresh.

### 20. How do Session, ViewState, cookies and Application differ?
Session keeps user-specific values across pages on the server. ViewState carries page/control state between postbacks in a hidden field. Cookies are stored in the browser. Application state is shared by all users of the application.

### 21. Why do we validate in C#?
Browser checks can be bypassed, so the server checks data before saving. TryParse safely reports invalid input. Common Web Forms validators are RequiredField, Range, Compare, RegularExpression and CustomValidator; our itinerary uses explicit C# checks.

### 22. Which cards are used? What does Repeater do?
Our cards are HTML div elements styled with CSS, not a special .NET Card control. asp:Repeater repeats a template for each object. We set DataSource and call DataBind; Eval reads fields in the template.

### 23. What does runat="server" mean? What is an event?
It makes an element available as a server control. An event represents an action, such as a Button Click. btnGenerate_Click handles Generate; it calls ProcessPlan to validate settings, calculate and display the itinerary.

**State is not permanent storage**
Helper stores UserId and UserName in Session. With the current in-process setup, login state can be lost when IIS restarts. Saved plans remain in SQL and can be reopened after signing in again. Do not put passwords in ViewState.

References: [Microsoft: page life cycle](https://learn.microsoft.com/en-us/previous-versions/aspnet/ms178472(v=vs.100)); [State management](https://learn.microsoft.com/en-us/previous-versions/aspnet/75x4ha6s(v=vs.100))

## Database and ADO.NET
Follow the flow: page event -> C# data method -> SQL -> result.

### 24. What is ADO.NET? Which database do we use?
ADO.NET provides .NET classes for connecting to data sources and running commands. We use System.Data.SqlClient with SQL Server LocalDB. Web.config holds the connection string and the database file is in App_Data.

### 25. What do SqlConnection, SqlCommand and SqlDataAdapter do?
SqlConnection opens a database connection. SqlCommand runs parameterized SQL. SqlDataAdapter fills an in-memory DataTable. Database.cs wraps these operations so page code stays shorter.

### 26. What are ExecuteNonQuery, ExecuteScalar and ExecuteReader?
ExecuteNonQuery runs commands such as INSERT, UPDATE and DELETE and returns affected-row information. ExecuteScalar returns the first column of the first row. ExecuteReader gives a forward-only reader for result rows.

### 27. What is DataReader versus DataTable or DataSet?
A DataReader reads results sequentially while its connection stays open. A DataTable holds rows in memory; a DataSet can contain several tables and relations. Our GetTable method fills a DataTable and returns it after the connection is disposed.

### 28. What are primary keys, foreign keys and normalization?
A primary key uniquely identifies a row. A foreign key links a row to a related table. Normalization reduces unnecessary repetition. ItineraryDays stores one row per day instead of Day1, Day2 and Day3 columns in Bookings.

### 29. Why use SQL parameters and check the user ID?
Parameters keep values separate from SQL syntax, reducing SQL-injection risk. Ownership is a separate check: a saved trip can be read only when its UserId matches the signed-in user. A hidden trip ID is not access control.

### 30. Why use a transaction and using blocks?
A transaction makes saving the trip and every day one unit: commit all changes or roll back on failure. using disposes connections, commands and transactions even when an exception occurs. This prevents a partly saved itinerary and resource leaks.

| Relationship | Meaning |
| --- | --- |
| Users -> Bookings | One user can save many trips. |
| Destinations -> Bookings | Many trips can use one destination. |
| Bookings -> ItineraryDays | One trip has many day rows; BookingId is the link. |
| Unique BookingId + DayNumber | The same day cannot be inserted twice for one trip. |

References: [Microsoft: ADO.NET](https://learn.microsoft.com/en-us/dotnet/framework/data/adonet/ado-net-overview); [DataReader](https://learn.microsoft.com/en-us/dotnet/framework/data/adonet/retrieving-data-using-a-datareader); [Transactions](https://learn.microsoft.com/en-us/dotnet/framework/data/adonet/local-transactions)

## Your itinerary logic
These answers come from the actual project code.

### 31. What problem does the website solve, and what does the user enter?
It organizes a trip into daily places and an affordable estimate. The user selects a destination, start date, 1-7 days, 1-6 travelers and a total group budget.

### 32. Where do the fixed places and prices come from?
Itinerary.cs contains a destination-wise array of morning, afternoon and evening places, plus base rates. These are fixed project planning allowances, not live hotel prices. The server recalculates them when saving.

### 33. How is the estimated total calculated?
Add each day's stay, food, local transport and sightseeing cost per person. Add the daily totals, then multiply by travelers. A three-day trip has two nights; the final day has no overnight stay charge.

**Remember this example**
Goa / 3 days / 2 travelers / group budget Rs. 20,000
Daily costs per person: Rs. 3,000 + 3,000 + 1,500.
Estimated total = Rs. 7,500 x 2 = Rs. 15,000. Remaining = Rs. 5,000.

### 34. How do Budget, Standard and Comfort work?
The highest affordable level is selected: Budget uses 1x base rates, Standard 1.5x, Comfort 2x. For that Goa example, the totals are Rs. 15,000, 22,500 and 30,000. Remaining money is not automatically spent.

### 35. How can a trip become Completed?
The end date is start date + number of days - 1. Before the start it is Upcoming; from start through end it is Ongoing; after the end it is Completed. This is calculated when the plan is read, using the server date.

### 36. When is cancellation allowed? Why keep IDs internally?
Only the owner can cancel a trip before its start date. Cancelled takes priority over date-based status. Trip IDs are hidden from the display but remain internally for database relationships and loading the correct trip.

### 37. What input errors are rejected?
C# checks the destination, start date from today to one year ahead, day/traveler limits and positive budget with at most two decimal places. A budget below the minimum shows a shortfall and cannot be saved, even if browser controls are bypassed.

**Be precise with the examiner**
Completed means the planned dates have passed, not that a visit was verified. The destination card price is a reference amount; the itinerary total uses its own day-based calculation. Travel to/from the destination is excluded.

## Viva practice and GitHub
Use your own words. Explain one real example before adding detail.

### 38. Where is CRUD in the website?
Create: save an itinerary. Read: reopen it in My Trips. Update: edit a profile or cancel a future trip. Delete: remove a favorite. Cancellation updates status; it does not delete the trip. Saved-itinerary editing/deletion is not implemented.

### 39. Is the website fully secure?
It has server validation, SQL parameters and trip ownership checks, but it is a local academic demo. Existing passwords are stored as plain text. Public use would require secure password hashing and a broader security review.

### 40. What are Git, GitHub, commit, push and .gitignore?
Git tracks versions locally; GitHub hosts the repository online. A commit records a local snapshot; push uploads commits. .gitignore excludes generated files and local databases, but cannot remove an already tracked file. Our repository is private.

### 41. What improvements could be added later?
Edit saved itineraries, live price sources, maps and stronger authentication. These are future features. Git history began during final preparation on 29 November 2026; it does not represent earlier months of work.

**Practise this three-minute demonstration**
1. Sign in; choose Goa, 3 days, 2 travelers and a future date.
2. Enter Rs. 20,000: explain the Rs. 15,000 estimate. Try Rs. 10,000 to show validation; restore Rs. 20,000.
3. Save, reopen from My Trips, then cancel the future trip.
4. Show one C# method and your GitHub commit history.

| Open this file | Explain this |
| --- | --- |
| Site.Master / TripPlanner.aspx | Shared layout, controls and Repeater cards. |
| TripPlanner.aspx.cs | ReadSettings, button events and validation. |
| Code/Itinerary.cs | CreateQuote, fixed places, costs and GetStatus. |
| Code/ItineraryData.cs / Database.cs | SQL parameters, saving and transaction. |
| Code/Models.cs / Helper.cs | Inheritance, override and Session login. |

**Tonight: about 30 minutes**
Read pages 1-4, explain pages 5-6 aloud, then run the demo once. If asked about your contribution, name the work you actually did. If unsure, explain what you know and point to the relevant code.

[Your private GitHub repository](https://github.com/shreyasbagda/travel-itinerary-planner-dotnet)
