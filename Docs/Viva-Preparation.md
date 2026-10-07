# TCIE-II Voice-Viva Preparation (5 Marks)

Short, correct answers you can say in your own words.

---

## A. About the project

**Q. What is your project?**
Travel Planner is an ASP.NET Web Forms website where a user can search Indian destinations, view details, plan and book a trip, save favourites and manage bookings.

**Q. Why did you choose it?**
It covers all the concepts of the subject — master pages, server controls, form handling, and a normalized database with full CRUD.

**Q. Which technologies did you use?**
ASP.NET Web Forms with C# (.NET Framework 4.8), HTML and CSS for the layout, and SQL Server for the database. Visual Studio 2022 is the IDE.

---

## B. Layout Creation (10 Marks)

**Q. How many pages are there?**
12 pages — Home, Login, Register, Destinations, Destination Details, Trip Planner, Booking Confirmation, My Trips, Favorites, Profile, About and Contact.

**Q. What is a Master Page?**
`Site.Master` holds the parts that are the same on every page — the navbar and the footer. Each page only writes its own content inside the `ContentPlaceHolder`. If I change the navbar once, it changes on all 12 pages.

**Q. What is a ContentPlaceHolder?**
It is the empty area in the master page where each child page puts its own content. My master has one called `MainContent`.

**Q. How are the pages connected?**
Three ways: normal `<a href="...">` links in the navbar and footer, and `Response.Redirect()` inside C# button click events — for example `btnPlanTrip_Click` redirects to `TripPlanner.aspx`.

**Q. How does the current menu item become blue?**
The `ActiveLink()` method in `Site.Master.cs` compares the current page name with the link name using `Request.Path`. If they match it returns the CSS class `"active"`.

**Q. Difference between a HTML control and a server control?**
A server control has `runat="server"`, so C# can read and change it on the server — for example `<asp:TextBox>`. A plain HTML control cannot be accessed from the code-behind.

**Q. What is code-behind?**
The C# file attached to a page (`Login.aspx.cs`). The `.aspx` file is the design, the `.cs` file is the logic. They are joined by the `Inherits` attribute in the page directive.

**Q. What is a postback?**
When the user clicks a server button, the page sends itself back to the server, the C# event runs, and the page is sent back to the browser. `IsPostBack` tells us whether it is the first load or a postback — I use it in `BookingConfirmation.aspx.cs`.

**Q. You did not use JavaScript validation. How do you validate?**
All checking is done in C# in the code-behind — empty fields, email must contain `@`, password length, and password match. Server-side validation is safer because the user cannot bypass it.

**Q. Why is the layout responsive / how did you build it?**
The CSS uses a fixed 1140px container with `max-width`, and Flexbox rows so the cards line up evenly. All colours, radii and spacing come from the approved UI design.

---

## C. Database Design (5 Marks)

**Q. How many tables and which ones?**
7 tables — Users, Categories, Destinations, BookingStatus, Bookings, Favorites and ContactMessages.

**Q. What is a Primary Key?**
A column that uniquely identifies each row and cannot be NULL. Example: `UserId` in Users.

**Q. What is a Foreign Key?**
A column that points to the primary key of another table, so the data stays valid. Example: `Bookings.UserId` refers to `Users.UserId`.

**Q. Explain your relationships.**
- Users 1:M Bookings — one user books many trips
- Destinations 1:M Bookings
- BookingStatus 1:M Bookings
- Categories 1:M Destinations
- Users M:M Destinations through the **Favorites** junction table

**Q. Why do you need the Favorites table?**
Because one user can save many destinations and one destination can be saved by many users. A many-to-many relationship cannot be stored directly, so a junction table splits it into two one-to-many relationships.

**Q. Is your database normalized? Explain.**
Yes, up to 3NF.
- **1NF** — every column holds a single value, no repeating groups.
- **2NF** — each table has a single-column primary key, so there are no partial dependencies.
- **3NF** — no non-key column depends on another non-key column. Category name is stored only in `Categories` and status name only in `BookingStatus`; the other tables store just the ID.

**Q. Why is BookingStatus a separate table instead of a text column?**
So the words "Upcoming / Completed / Cancelled" are not repeated in every booking row. It removes redundancy and avoids spelling mistakes.

**Q. What is CRUD?**
Create, Read, Update, Delete — the four database operations. Example in my project: Register = Create a user, My Trips = Read bookings, Cancel booking = Update the status, Remove favourite = Delete a row.

**Q. Which constraints did you use?**
`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` (email, booking code, and the user+destination pair in Favorites), `CHECK` (rating between 0 and 5, travelers greater than 0) and `DEFAULT` (GETDATE() for dates).

**Q. What is IDENTITY?**
It makes SQL Server generate the ID automatically for each new row (1, 2, 3 …), so I never insert the primary key myself.

---

## C2. The database FILE (.mdf) — asked in lab

**Q. Which database are you using?**
SQL Server. The database is `TravelPlannerDB` and it is stored as an `.mdf` file inside my project's `App_Data` folder.

**Q. What is an .mdf file?**
It is the **primary data file** of a SQL Server database. It holds the actual database — the tables, the columns, the keys and all the rows. Every SQL Server database has one.

**Q. What is the .ldf file then?**
It is the **log data file**, the transaction log. It records every insert, update and delete so SQL Server can roll a change back or recover the database if something fails. The two files always go together.

**Q. Is there any other type?**
Yes, `.ndf` — a secondary data file. It is optional and is used only for very large databases that need to be spread across several disks. My project does not use one.

**Q. Where is your .mdf file?**
In the project, at `TravelPlanner\App_Data\TravelPlannerDB.mdf`, along with `TravelPlannerDB_log.ldf`. I can show it in Solution Explorer.

**Q. Why did you keep it in App_Data and not somewhere else?**
Three reasons:
1. The database file travels with the project, so I can copy the project to another computer and the data is still there.
2. `|DataDirectory|` in the connection string automatically points to `App_Data`, so the connection string never has to be changed.
3. IIS blocks all requests to `App_Data`, so nobody can download the database through the browser. It is the standard, secure place for it.

**Q. Show me your connection string and explain it.**
It is in `Web.config`:
```
Data Source=(LocalDB)\MSSQLLocalDB;
AttachDbFilename=|DataDirectory|\TravelPlannerDB.mdf;
Integrated Security=True
```
- `Data Source` — which SQL Server engine to use; LocalDB is the lightweight one that comes with Visual Studio.
- `AttachDbFilename` — attach this database file at runtime.
- `|DataDirectory|` — a placeholder that ASP.NET replaces with the full path of the `App_Data` folder.
- `Integrated Security=True` — log in using my Windows account, so no username or password is written in the file.

**Q. Why is the connection string kept in Web.config instead of in the C# code?**
So it is written in one place only. If the server or database name changes, I edit one line in `Web.config` instead of editing every page. It is read in C# with `ConfigurationManager.ConnectionStrings["TravelPlannerDB"].ConnectionString`.

**Q. If the database were created on the server instead, where would the .mdf be?**
It would be in the SQL Server data folder, not in my project — usually `C:\Users\<my-name>\TravelPlannerDB.mdf` for LocalDB. I can find the exact path with:
```sql
SELECT name, physical_name FROM sys.master_files
WHERE database_id = DB_ID('TravelPlannerDB');
```

**Q. What is LocalDB?**
A small, free version of SQL Server Express that runs on demand for development. It installs with Visual Studio, needs no separate server setup, and uses the same SQL language, so the same code works later with full SQL Server.

**Q. How did you create the .mdf?**
Right-click the project → **Add → New Item → Service-based Database**, named it `TravelPlannerDB.mdf`. Visual Studio put it in `App_Data`. Then I opened it, chose **New Query**, and ran my `TravelPlannerDB-Tables.sql` script to create the 7 tables and insert the sample data.

---

## D. Questions they may ask about the next stage

**Q. How will you connect the database?**
Using ADO.NET — `SqlConnection`, `SqlCommand` and `SqlDataReader`, with the connection string already written in `Web.config`. I will use parameters (`@Email`) to prevent SQL injection.

**Q. What state management will you use?**
`Session` to keep the logged-in user's ID across pages, `ViewState` to keep control values during postbacks (it is already working in my Profile page edit form), and `Application` state for site-wide values.

**Q. Which OOP concepts will you apply?**
Classes for `User`, `Destination` and `Booking` with properties (encapsulation), a base `Person` class that `User` inherits from, and a common data-access class.

---

## E. Quick facts to remember

| Question | Answer |
|---|---|
| File that holds navbar and footer | `Site.Master` |
| File that holds all colours | `Content/site.css` |
| Number of pages | 12 |
| Number of tables | 7 |
| Normal form achieved | 3NF |
| Junction table | `Favorites` |
| Framework version | .NET Framework 4.8 |
| Validation type used | Server-side C# (no JavaScript / jQuery) |
| Database name | TravelPlannerDB |
| Database file | `App_Data\TravelPlannerDB.mdf` (+ `_log.ldf`) |
| .mdf means | Primary data file — holds the tables and rows |
| .ldf means | Log data file — holds the transaction log |
| Database engine | SQL Server LocalDB |
