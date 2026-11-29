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

