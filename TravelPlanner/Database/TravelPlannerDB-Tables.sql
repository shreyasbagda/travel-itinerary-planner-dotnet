/* ============================================================
   TRAVEL PLANNER - TABLES AND SAMPLE DATA
   Subject : Enterprise Computing Through .NET Frameworks (CE545)
   Submitted for : TCIE-II (Database Design)

   USE THIS FILE when your database is the .mdf file kept inside
   the App_Data folder of the project.

   There is no CREATE DATABASE line in this file, because the .mdf
   file IS the database - Visual Studio already created it for you.

   How to run this file:
   1. In Solution Explorer, double-click App_Data\TravelPlannerDB.mdf
   2. SQL Server Object Explorer opens on the left
   3. Right-click TravelPlannerDB  ->  New Query
   4. Paste everything below and press Execute (the green play button)

   (If you instead want the database created on the SQL Server itself,
    use the other file: TravelPlannerDB-ServerVersion.sql)
   ============================================================ */


/* ============================================================
   TABLE 1 : Users
   Stores one row for every registered user.
   Primary Key : UserId
   ============================================================ */
CREATE TABLE Users
(
    UserId       INT IDENTITY(1,1) NOT NULL,
    FullName     VARCHAR(100)      NOT NULL,
    Email        VARCHAR(100)      NOT NULL,
    Password     VARCHAR(100)      NOT NULL,
    Phone        VARCHAR(15)       NULL,
    City         VARCHAR(50)       NULL,
    CreatedDate  DATETIME          NOT NULL DEFAULT GETDATE(),

    CONSTRAINT PK_Users PRIMARY KEY (UserId),
    CONSTRAINT UQ_Users_Email UNIQUE (Email)
);
GO


/* ============================================================
   TABLE 2 : Categories
   Beach / Mountain / City / Heritage.
   Kept in a separate table so that the category name is not
   repeated in every destination row (removes redundancy).
   Primary Key : CategoryId
   ============================================================ */
CREATE TABLE Categories
(
    CategoryId    INT IDENTITY(1,1) NOT NULL,
    CategoryName  VARCHAR(50)       NOT NULL,

    CONSTRAINT PK_Categories PRIMARY KEY (CategoryId),
    CONSTRAINT UQ_Categories_Name UNIQUE (CategoryName)
);
GO


/* ============================================================
   TABLE 3 : Destinations
   Stores the places shown on the Destinations page.
   Primary Key : DestinationId
   Foreign Key : CategoryId  ->  Categories(CategoryId)
   ============================================================ */
CREATE TABLE Destinations
(
    DestinationId    INT IDENTITY(1,1) NOT NULL,
    DestinationName  VARCHAR(100)      NOT NULL,
    CategoryId       INT               NOT NULL,
    Location         VARCHAR(100)      NOT NULL,
    State            VARCHAR(50)       NOT NULL,
    Rating           DECIMAL(2,1)      NOT NULL DEFAULT 0,
    EstimatedBudget  DECIMAL(10,2)     NOT NULL,
    Description      VARCHAR(500)      NULL,
    ImagePath        VARCHAR(200)      NULL,   -- picture file inside the Images folder

    CONSTRAINT PK_Destinations PRIMARY KEY (DestinationId),
    CONSTRAINT FK_Destinations_Categories FOREIGN KEY (CategoryId)
        REFERENCES Categories(CategoryId),
    CONSTRAINT CK_Destinations_Rating CHECK (Rating >= 0 AND Rating <= 5)
);
GO


/* ============================================================
   TABLE 4 : BookingStatus
   Upcoming / Completed / Cancelled.
   Primary Key : StatusId
   ============================================================ */
CREATE TABLE BookingStatus
(
    StatusId    INT IDENTITY(1,1) NOT NULL,
    StatusName  VARCHAR(20)       NOT NULL,

    CONSTRAINT PK_BookingStatus PRIMARY KEY (StatusId),
    CONSTRAINT UQ_BookingStatus_Name UNIQUE (StatusName)
);
GO


/* ============================================================
   TABLE 5 : Bookings
   One row for every trip booked by a user.
   Primary Key : BookingId
   Foreign Keys: UserId        ->  Users(UserId)
                 DestinationId ->  Destinations(DestinationId)
                 StatusId      ->  BookingStatus(StatusId)
   ============================================================ */
CREATE TABLE Bookings
(
    BookingId       INT IDENTITY(1,1) NOT NULL,
    BookingCode     VARCHAR(20)       NOT NULL,
    UserId          INT               NOT NULL,
    DestinationId   INT               NOT NULL,
    TravelDate      DATE              NOT NULL,
    NoOfTravelers   INT               NOT NULL,
    TotalAmount     DECIMAL(10,2)     NOT NULL,
    StatusId        INT               NOT NULL,
    BookingDate     DATETIME          NOT NULL DEFAULT GETDATE(),

    CONSTRAINT PK_Bookings PRIMARY KEY (BookingId),
    CONSTRAINT UQ_Bookings_Code UNIQUE (BookingCode),
    CONSTRAINT FK_Bookings_Users FOREIGN KEY (UserId)
        REFERENCES Users(UserId),
    CONSTRAINT FK_Bookings_Destinations FOREIGN KEY (DestinationId)
        REFERENCES Destinations(DestinationId),
    CONSTRAINT FK_Bookings_Status FOREIGN KEY (StatusId)
        REFERENCES BookingStatus(StatusId),
    CONSTRAINT CK_Bookings_Travelers CHECK (NoOfTravelers > 0)
);
GO


/* ============================================================
   TABLE 6 : Favorites
   Many to many link between Users and Destinations.
   The UNIQUE constraint stops the same destination from being
   saved twice by the same user.
   Primary Key : FavoriteId
   Foreign Keys: UserId, DestinationId
   ============================================================ */
CREATE TABLE Favorites
(
    FavoriteId     INT IDENTITY(1,1) NOT NULL,
    UserId         INT               NOT NULL,
    DestinationId  INT               NOT NULL,
    AddedDate      DATETIME          NOT NULL DEFAULT GETDATE(),

    CONSTRAINT PK_Favorites PRIMARY KEY (FavoriteId),
    CONSTRAINT FK_Favorites_Users FOREIGN KEY (UserId)
        REFERENCES Users(UserId),
    CONSTRAINT FK_Favorites_Destinations FOREIGN KEY (DestinationId)
        REFERENCES Destinations(DestinationId),
    CONSTRAINT UQ_Favorites_User_Destination UNIQUE (UserId, DestinationId)
);
GO


/* ============================================================
   TABLE 7 : ContactMessages
   Messages sent from the Contact page.
   Primary Key : MessageId
   ============================================================ */
CREATE TABLE ContactMessages
(
    MessageId    INT IDENTITY(1,1) NOT NULL,
    Name         VARCHAR(100)      NOT NULL,
    Email        VARCHAR(100)      NOT NULL,
    Message      VARCHAR(1000)     NOT NULL,
    SentDate     DATETIME          NOT NULL DEFAULT GETDATE(),

    CONSTRAINT PK_ContactMessages PRIMARY KEY (MessageId)
);
GO



/* ============================================================
   TABLE 8 : Reviews
   One row for every rating a user gives to a destination.
   The star rating shown on the website is the AVERAGE of these
   rows, so the rating is real data and not a fixed number.
   Primary Key : ReviewId
   Foreign Keys: DestinationId -> Destinations, UserId -> Users
   ============================================================ */
CREATE TABLE Reviews
(
    ReviewId       INT IDENTITY(1,1) NOT NULL,
    DestinationId  INT               NOT NULL,
    UserId         INT               NOT NULL,
    Rating         INT               NOT NULL,
    Comment        VARCHAR(500)      NULL,
    ReviewDate     DATETIME          NOT NULL DEFAULT GETDATE(),

    CONSTRAINT PK_Reviews PRIMARY KEY (ReviewId),
    CONSTRAINT FK_Reviews_Destinations FOREIGN KEY (DestinationId)
        REFERENCES Destinations(DestinationId),
    CONSTRAINT FK_Reviews_Users FOREIGN KEY (UserId)
        REFERENCES Users(UserId),
    CONSTRAINT CK_Reviews_Rating CHECK (Rating BETWEEN 1 AND 5),
    CONSTRAINT UQ_Reviews_User_Destination UNIQUE (UserId, DestinationId)
);
GO


/* ============================================================
   SAMPLE DATA
   ============================================================ */

INSERT INTO Categories (CategoryName) VALUES
('Beach'), ('Mountain'), ('City'), ('Heritage');
GO

INSERT INTO BookingStatus (StatusName) VALUES
('Upcoming'), ('Completed'), ('Cancelled');
GO

INSERT INTO Users (FullName, Email, Password, Phone, City) VALUES
('Rahul Sharma', 'rahul.sharma@email.com', 'rahul123', '+91 98765 43210', 'Ahmedabad'),
('Priya Patel',  'priya.patel@email.com',  'priya123', '+91 98200 11223', 'Mumbai'),
('Amit Desai',   'amit.desai@email.com',   'amit123',  '+91 99250 77881', 'Surat');
GO

INSERT INTO Destinations (DestinationName, CategoryId, Location, State, Rating, EstimatedBudget, Description, ImagePath) VALUES
('Goa',       1, 'Goa',       'Goa',              4.6, 18000, 'Famous for its beaches, water sports and nightlife. Visit Baga, Calangute and the old Portuguese churches of Old Goa.', 'Images/goa.jpg'),
('Manali',    2, 'Manali',    'Himachal Pradesh', 4.5, 12000, 'Hill station surrounded by snow covered mountains. Solang Valley, Rohtang Pass and the Hadimba temple are the main attractions.', 'Images/manali.jpg'),
('Jaipur',    4, 'Jaipur',    'Rajasthan',        4.4, 10000, 'The Pink City, known for Amber Fort, Hawa Mahal, City Palace and its colourful bazaars.', 'Images/jaipur.jpg'),
('Udaipur',   4, 'Udaipur',   'Rajasthan',        4.7, 11000, 'The City of Lakes. Explore City Palace, take a boat ride on Lake Pichola and visit Jag Mandir.', 'Images/udaipur.jpg'),
('Mumbai',    3, 'Mumbai',    'Maharashtra',      4.3, 15000, 'The financial capital of India with Marine Drive, the Gateway of India and Elephanta Caves.', 'Images/mumbai.jpg'),
('Ahmedabad', 3, 'Ahmedabad', 'Gujarat',          4.2,  8000, 'Heritage city on the Sabarmati river, known for Sabarmati Ashram, the riverfront and its street food.', 'Images/ahmedabad.jpg');
GO

INSERT INTO Bookings (BookingCode, UserId, DestinationId, TravelDate, NoOfTravelers, TotalAmount, StatusId) VALUES
('TP-2026-0142', 1, 4, '2026-08-22', 2, 22000, 1),
('TP-2026-0136', 1, 2, '2026-12-15', 4, 48000, 1),
('TP-2026-0089', 1, 1, '2026-03-05', 3, 54000, 2),
('TP-2025-0067', 2, 3, '2025-11-18', 2, 20000, 3);
GO

INSERT INTO Favorites (UserId, DestinationId) VALUES
(1, 1), (1, 4), (1, 2);
GO

INSERT INTO Reviews (DestinationId, UserId, Rating, Comment) VALUES
(1, 1, 5, 'Beaches were clean and the food was great. Best time to go is November.'),
(1, 2, 4, 'Loved the water sports, but it gets crowded in the evening.'),
(2, 1, 5, 'Snow everywhere in December. Solang Valley is a must visit.'),
(2, 3, 4, 'Very good hill station, roads can be slow during the season.'),
(3, 2, 4, 'Amber Fort and Hawa Mahal are beautiful. Markets are a bit costly.'),
(4, 1, 5, 'The lake view from City Palace is amazing. Boat ride is worth it.'),
(4, 3, 5, 'Very peaceful city, loved the evening boat ride on Lake Pichola.'),
(5, 2, 4, 'Marine Drive at night is lovely. Traffic is heavy in the day.'),
(6, 3, 4, 'Riverfront is well maintained and the street food is excellent.');
GO


/* ============================================================
   SAMPLE QUERIES USED BY THE WEBSITE (CRUD)
   ============================================================ */

-- Destinations page : read all destinations with their category name
SELECT d.DestinationId, d.DestinationName, c.CategoryName,
       d.Location, d.State, d.Rating, d.EstimatedBudget
FROM Destinations d
INNER JOIN Categories c ON d.CategoryId = c.CategoryId;
GO

-- My Trips page : read all bookings of one user
SELECT b.BookingCode, d.DestinationName, d.State,
       b.TravelDate, b.NoOfTravelers, s.StatusName
FROM Bookings b
INNER JOIN Destinations  d ON b.DestinationId = d.DestinationId
INNER JOIN BookingStatus s ON b.StatusId = s.StatusId
WHERE b.UserId = 1;
GO

-- Average star rating of every destination (used on the cards)
SELECT d.DestinationName,
       COUNT(r.ReviewId)              AS TotalReviews,
       ISNULL(AVG(CAST(r.Rating AS DECIMAL(3,2))), 0) AS AverageRating
FROM Destinations d
LEFT JOIN Reviews r ON d.DestinationId = r.DestinationId
GROUP BY d.DestinationName;
GO

-- Favorites page : read the saved destinations of one user
SELECT d.DestinationName, d.State, d.Rating, d.EstimatedBudget
FROM Favorites f
INNER JOIN Destinations d ON f.DestinationId = d.DestinationId
WHERE f.UserId = 1;
GO
-- Run against this project's database. Safe to run again; no rows are removed.
SET XACT_ABORT ON;
BEGIN TRANSACTION;
IF COL_LENGTH('dbo.Bookings', 'PlannedBudget') IS NULL
    ALTER TABLE dbo.Bookings ADD PlannedBudget DECIMAL(12,2) NULL;
-- A GUID is used briefly inside the save transaction before TP-year-id is set.
IF COL_LENGTH('dbo.Bookings', 'BookingCode') < 40
    ALTER TABLE dbo.Bookings ALTER COLUMN BookingCode VARCHAR(40) NOT NULL;
IF OBJECT_ID('dbo.ItineraryDays', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.ItineraryDays
    (
        ItineraryDayId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        BookingId INT NOT NULL,
        DayNumber INT NOT NULL,
        Morning NVARCHAR(200) NOT NULL,
        Afternoon NVARCHAR(200) NOT NULL,
        Evening NVARCHAR(200) NOT NULL,
        EstimatedCost DECIMAL(10,2) NOT NULL,
        CONSTRAINT FK_ItineraryDays_Bookings FOREIGN KEY (BookingId) REFERENCES dbo.Bookings(BookingId),
        CONSTRAINT UQ_ItineraryDays_BookingDay UNIQUE (BookingId, DayNumber),
        CONSTRAINT CK_ItineraryDays_Number CHECK (DayNumber BETWEEN 1 AND 7),
        CONSTRAINT CK_ItineraryDays_Cost CHECK (EstimatedCost BETWEEN 0 AND 100000),
        CONSTRAINT CK_ItineraryDays_Activities CHECK (LEN(LTRIM(RTRIM(Morning))) > 0 AND LEN(LTRIM(RTRIM(Afternoon))) > 0 AND LEN(LTRIM(RTRIM(Evening))) > 0)
    );
END;
COMMIT TRANSACTION;
GO

