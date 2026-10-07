# Travel Planner — TCIE-II (CIE-2) Submission

**Subject:** Enterprise Computing Through .NET Frameworks (CE545)
**Technology:** ASP.NET Web Forms · C# · HTML · CSS · SQL Server

---

## How this submission maps to the TCIE-II rubric (20 marks)

| Rubric parameter | Marks | What is submitted | Where |
|---|---|---|---|
| **Layout Creation** | 10 | 12 web pages built exactly as the approved UI design, all connected through a shared navbar, footer and button navigation | `TravelPlanner\*.aspx` + `Site.Master` |
| **Database Design** | 5 | 7 normalized tables (3NF) with primary keys, foreign keys, unique and check constraints, sample data, ER diagram and a complete CRUD plan | `TravelPlanner\Database\*.sql` + `Docs\Database-Design-and-CRUD-Plan.md` |
| **Voice-Viva** | 5 | Prepared question bank with answers | `Docs\Viva-Preparation.md` |

---

## Folder contents

```
TravelPlanner\
├── TravelPlanner.sln                     Open this in Visual Studio
├── README.md                             This file
├── Docs\
│   ├── How-To-Open-In-Visual-Studio.md   Step-by-step setup guide
│   ├── Database-Design-and-CRUD-Plan.md  Tables, relationships, normalization, CRUD
│   └── Viva-Preparation.md               Viva questions with answers
└── TravelPlanner\
    ├── Site.Master (+ .cs)               Navbar and footer used by all pages
    ├── Default.aspx                      Home
    ├── Login.aspx / Register.aspx        Account pages
    ├── Destinations.aspx                 Listing with search and filters
    ├── DestinationDetails.aspx           Single destination
    ├── TripPlanner.aspx                  Booking form + budget summary
    ├── BookingConfirmation.aspx          Success page with Booking ID
    ├── MyTrips.aspx                      Bookings table with status badges
    ├── Favorites.aspx                    Saved destinations
    ├── Profile.aspx                      View and edit profile
    ├── About.aspx / Contact.aspx         Information pages
    ├── Code\                             C# classes
    │   ├── Models.cs                         Person, User, Destination, Booking, Review
    │   ├── Database.cs                       ADO.NET connection and query helpers
    │   ├── TravelData.cs                     every database operation, grouped by table
    │   └── Helper.cs                         star rating + session (logged in user)
    ├── Images\                           destination pictures
    ├── Content\site.css                  All styling from the UI design
    ├── App_Data\                         TravelPlannerDB.mdf lives here
    ├── Database\
    │   ├── CreateDatabase.bat                Double-click - builds the whole database
    │   ├── TravelPlannerDB-Tables.sql        Tables + data (use with the App_Data .mdf)
    │   └── TravelPlannerDB-ServerVersion.sql Same, but creates the DB on SQL Server
    └── Web.config                        Connection string and settings
```

---

## Page navigation map

```
                    ┌──────────── Navbar (on every page) ────────────┐
                    │ Home  Destinations  My Trips  Favorites        │
                    │ About  Contact          [Login] [Register]     │
                    └────────────────────────────────────────────────┘

Home ──► Destinations ──► Destination Details ──► Trip Planner
                                   │                    │
                                   ▼                    ▼
                              Favorites        Booking Confirmation
                                                        │
                                                        ▼
                                                    My Trips
Login ◄──► Register              Profile ──► (Edit mode on same page)
```

---

## Notes for the examiner

- **No JavaScript or jQuery validation is used.** All form checking is done on the server in C# code-behind, which is safer and easier to read.
- **The website is connected to the database.** Destinations, search, category filters, login, registration, bookings, favorites and reviews all read and write real rows through ADO.NET with parameters.
- The star rating on every card is `AVG(Reviews.Rating)` calculated by SQL, not a fixed number.
- The logged in user is kept in **Session** state, so the navbar shows the name and the booking pages know whose trip it is.
- OOP: `Person` is a base class, `User` inherits from it and overrides `GetDisplayName()`. Model classes live in `Code\Models.cs`.

### Before you run it the first time
The database has a new **Reviews** table. Double-click
`TravelPlanner\Database\CreateDatabase.bat` once to rebuild
`App_Data\TravelPlannerDB.mdf` with all 8 tables and the sample data.

### Test login
| Email | Password |
|---|---|
| rahul.sharma@email.com | rahul123 |
| priya.patel@email.com | priya123 |

---

## Quick start

1. Double-click `TravelPlanner.sln`.
2. Press `Ctrl + F5` to run.
3. To create the database, double-click `TravelPlanner\Database\CreateDatabase.bat`. It creates `App_Data\TravelPlannerDB.mdf` with all 7 tables and the sample data.

Full instructions: `Docs\How-To-Open-In-Visual-Studio.md`
