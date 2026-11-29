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
