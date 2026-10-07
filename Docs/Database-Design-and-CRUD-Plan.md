# Travel Planner — Database Design & CRUD Plan

**Subject:** Enterprise Computing Through .NET Frameworks (CE545)
**Component:** TCIE-II — Database Design (5 Marks)

---

## 1. Tables at a glance

| # | Table | Purpose | Primary Key | Foreign Keys |
|---|-------|---------|-------------|--------------|
| 1 | **Users** | Registered users of the website | UserId | — |
| 2 | **Categories** | Beach, Mountain, City, Heritage | CategoryId | — |
| 3 | **Destinations** | Places shown on the Destinations page | DestinationId | CategoryId → Categories |
| 4 | **BookingStatus** | Upcoming, Completed, Cancelled | StatusId | — |
| 5 | **Bookings** | Trips booked by users | BookingId | UserId → Users, DestinationId → Destinations, StatusId → BookingStatus |
| 6 | **Favorites** | Destinations saved by a user | FavoriteId | UserId → Users, DestinationId → Destinations |
| 7 | **ContactMessages** | Messages from the Contact page | MessageId | — |
| 8 | **Reviews** | Star rating + comment a user leaves on a destination | ReviewId | DestinationId → Destinations, UserId → Users |

---

## 2. Relationships

| Relationship | Type | Meaning |
|---|---|---|
| Users → Bookings | One-to-Many | One user can book many trips |
| Destinations → Bookings | One-to-Many | One destination can appear in many bookings |
| BookingStatus → Bookings | One-to-Many | One status is used by many bookings |
| Categories → Destinations | One-to-Many | One category has many destinations |
| Users ↔ Destinations (via Favorites) | Many-to-Many | A user saves many destinations; a destination is saved by many users |
| Users ↔ Destinations (via Reviews) | Many-to-Many | A user reviews many destinations; a destination is reviewed by many users |

`Favorites` and `Reviews` are **junction (bridge) tables** — each one resolves a
many-to-many relationship between Users and Destinations into two one-to-many links.

**The star rating is real data.** The number shown on a card is
`AVG(Reviews.Rating)` for that destination, calculated by the SQL query — it is
not a fixed number typed into the page.

---

## 3. Normalization

| Form | How this design satisfies it |
|---|---|
| **1NF** | Every column holds one single value. No repeating groups — for example a user's bookings are stored as separate rows in `Bookings`, not as a list inside `Users`. |
| **2NF** | Every table has a single-column primary key (`IDENTITY`), so no column depends on only part of a key. All non-key columns depend on the whole key. |
| **3NF** | No non-key column depends on another non-key column. Category name is kept in `Categories` (not repeated in `Destinations`), and status name is kept in `BookingStatus` (not repeated in `Bookings`) — only the ID is stored. |

**Constraints used:** `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` (Email, BookingCode, User+Destination pair), `CHECK` (Rating 0–5, Travelers > 0), `DEFAULT` (GETDATE()).

---

## 4. CRUD plan — which page does what

| Page | Table used | C | R | U | D |
|---|---|:-:|:-:|:-:|:-:|
| Register.aspx | Users | ✔ | | | |
| Login.aspx | Users | | ✔ | | |
| Profile.aspx | Users | | ✔ | ✔ | |
| Default.aspx (Home) | Destinations | | ✔ | | |
| Destinations.aspx | Destinations, Categories | | ✔ | | |
| DestinationDetails.aspx | Destinations | | ✔ | | |
| TripPlanner.aspx | Bookings, Destinations | ✔ | ✔ | | |
| BookingConfirmation.aspx | Bookings | | ✔ | | |
| MyTrips.aspx | Bookings, Destinations, BookingStatus | | ✔ | ✔ | |
| Favorites.aspx | Favorites, Destinations | ✔ | ✔ | | ✔ |
| Contact.aspx | ContactMessages | ✔ | | | |
| DestinationDetails.aspx (reviews) | Reviews | ✔ | ✔ | ✔ | |
| About.aspx | — (static page) | | | | |

**Legend:** C = Create (INSERT), R = Read (SELECT), U = Update (UPDATE), D = Delete (DELETE)

---

## 5. Main SQL operations

```sql
-- CREATE : register a new user
INSERT INTO Users (FullName, Email, Password, Phone, City)
VALUES (@FullName, @Email, @Password, @Phone, @City);

-- READ : login check
SELECT UserId, FullName FROM Users
WHERE Email = @Email AND Password = @Password;

-- READ : destinations with category name
SELECT d.DestinationId, d.DestinationName, c.CategoryName, d.Rating, d.EstimatedBudget
FROM Destinations d
INNER JOIN Categories c ON d.CategoryId = c.CategoryId;

-- CREATE : book a trip
INSERT INTO Bookings (BookingCode, UserId, DestinationId, TravelDate,
                      NoOfTravelers, TotalAmount, StatusId)
VALUES (@BookingCode, @UserId, @DestinationId, @TravelDate,
        @NoOfTravelers, @TotalAmount, 1);

-- UPDATE : cancel a booking
UPDATE Bookings SET StatusId = 3 WHERE BookingId = @BookingId;

-- DELETE : remove from favorites
DELETE FROM Favorites
WHERE UserId = @UserId AND DestinationId = @DestinationId;

-- CREATE : leave a review
INSERT INTO Reviews (DestinationId, UserId, Rating, Comment)
VALUES (@DestinationId, @UserId, @Rating, @Comment);

-- READ : average star rating used on every card
SELECT d.DestinationName,
       ISNULL(AVG(CAST(r.Rating AS DECIMAL(3,2))), 0) AS AverageRating,
       COUNT(r.ReviewId) AS TotalReviews
FROM Destinations d
LEFT JOIN Reviews r ON d.DestinationId = r.DestinationId
GROUP BY d.DestinationName;
```

---

## 7. How the Booking ID is generated

`Bookings.BookingId` is an **IDENTITY** column, so SQL Server gives every new row
its own number automatically (1, 2, 3 …). After the INSERT, `SCOPE_IDENTITY()`
reads back the number of the row that was just created, and C# formats it:

```
TP  -  2026  -  0142
|       |        |
|       |        +--  BookingId padded to 4 digits  (142 -> "0142")
|       +-----------  year of travel
+-------------------  fixed prefix for Travel Planner
```

Because `BookingId` is an identity column and `BookingCode` has a UNIQUE
constraint, two bookings can never end up with the same ID. The code lives in
`TravelData.CreateBooking()`.

---

## 6. Sample data included

- 4 categories, 3 booking statuses
- 3 users
- 6 destinations (Goa, Manali, Jaipur, Udaipur, Mumbai, Ahmedabad)
- 4 bookings, 3 favorites, 9 reviews

Run `TravelPlannerDB-Tables.sql` once to create everything.

---

## 8. Where the database physically lives

A SQL Server database is stored as two files on disk:

| File | Full name | What it holds |
|---|---|---|
| `TravelPlannerDB.mdf` | Primary **data** file | The tables, the columns, the keys and all the rows |
| `TravelPlannerDB_log.ldf` | **Log** data file | A record of every insert / update / delete, used for rollback and recovery |

In this project both files are kept inside the **`App_Data`** folder, so the
database travels with the project. `Web.config` points to it using:

```
AttachDbFilename=|DataDirectory|\TravelPlannerDB.mdf
```

`|DataDirectory|` automatically resolves to the `App_Data` folder, so the
connection string does not need to change on a different computer.

To confirm the exact path of any attached database:

```sql
SELECT name, physical_name
FROM sys.master_files
WHERE database_id = DB_ID('TravelPlannerDB');
```
