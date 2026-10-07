using System;
using System.Collections.Generic;
using System.Data;

namespace TravelPlanner
{
    /// <summary>
    /// Every database operation of the website, grouped by table.
    /// The pages only call these methods, they never write SQL themselves.
    /// </summary>
    public static class TravelData
    {
        // =====================================================
        //  DESTINATIONS
        // =====================================================

        /// <summary>
        /// Reads destinations, optionally filtered by the search box
        /// and by the category buttons. The average star rating is
        /// calculated from the Reviews table.
        /// </summary>
        public static List<Destination> GetDestinations(string search, int categoryId)
        {
            string sql = @"
                SELECT  d.DestinationId, d.DestinationName, c.CategoryName,
                        d.Location, d.State, d.EstimatedBudget,
                        d.Description, d.ImagePath,
                        ISNULL(AVG(CAST(r.Rating AS DECIMAL(3,2))), 0) AS AverageRating,
                        COUNT(r.ReviewId) AS TotalReviews
                FROM        Destinations d
                INNER JOIN  Categories   c ON d.CategoryId = c.CategoryId
                LEFT  JOIN  Reviews      r ON d.DestinationId = r.DestinationId
                WHERE  (@Search = '' OR d.DestinationName LIKE '%' + @Search + '%'
                                     OR d.Location        LIKE '%' + @Search + '%'
                                     OR d.State           LIKE '%' + @Search + '%')
                  AND  (@CategoryId = 0 OR d.CategoryId = @CategoryId)
                GROUP BY d.DestinationId, d.DestinationName, c.CategoryName,
                         d.Location, d.State, d.EstimatedBudget,
                         d.Description, d.ImagePath
                ORDER BY d.DestinationName";

            DataTable table = Database.GetTable(sql,
                Database.P("@Search", search ?? ""),
                Database.P("@CategoryId", categoryId));

            return ToDestinationList(table);
        }

        /// <summary>The 6 destinations shown on the Home page.</summary>
        public static List<Destination> GetPopularDestinations()
        {
            return GetDestinations("", 0);
        }

        public static Destination GetDestination(int destinationId)
        {
            string sql = @"
                SELECT  d.DestinationId, d.DestinationName, c.CategoryName,
                        d.Location, d.State, d.EstimatedBudget,
                        d.Description, d.ImagePath,
                        ISNULL(AVG(CAST(r.Rating AS DECIMAL(3,2))), 0) AS AverageRating,
                        COUNT(r.ReviewId) AS TotalReviews
                FROM        Destinations d
                INNER JOIN  Categories   c ON d.CategoryId = c.CategoryId
                LEFT  JOIN  Reviews      r ON d.DestinationId = r.DestinationId
                WHERE   d.DestinationId = @Id
                GROUP BY d.DestinationId, d.DestinationName, c.CategoryName,
                         d.Location, d.State, d.EstimatedBudget,
                         d.Description, d.ImagePath";

            List<Destination> list = ToDestinationList(
                Database.GetTable(sql, Database.P("@Id", destinationId)));

            return list.Count > 0 ? list[0] : null;
        }

        public static DataTable GetCategories()
        {
            return Database.GetTable("SELECT CategoryId, CategoryName FROM Categories ORDER BY CategoryId");
        }

        private static List<Destination> ToDestinationList(DataTable table)
        {
            List<Destination> list = new List<Destination>();

            foreach (DataRow row in table.Rows)
            {
                Destination d = new Destination();
                d.DestinationId = Convert.ToInt32(row["DestinationId"]);
                d.DestinationName = row["DestinationName"].ToString();
                d.CategoryName = row["CategoryName"].ToString();
                d.Location = row["Location"].ToString();
                d.State = row["State"].ToString();
                d.EstimatedBudget = Convert.ToDecimal(row["EstimatedBudget"]);
                d.Description = row["Description"].ToString();
                d.ImagePath = row["ImagePath"].ToString();
                d.AverageRating = Convert.ToDecimal(row["AverageRating"]);
                d.TotalReviews = Convert.ToInt32(row["TotalReviews"]);
                list.Add(d);
            }

            return list;
        }

        // =====================================================
        //  USERS
        // =====================================================

        /// <summary>Returns the user if the email and password match, else null.</summary>
        public static User Login(string email, string password)
        {
            string sql = @"SELECT UserId, FullName, Email, Password, Phone, City, CreatedDate
                           FROM Users WHERE Email = @Email AND Password = @Password";

            DataTable table = Database.GetTable(sql,
                Database.P("@Email", email),
                Database.P("@Password", password));

            return table.Rows.Count == 0 ? null : ToUser(table.Rows[0]);
        }

        public static bool EmailExists(string email)
        {
            object count = Database.GetValue(
                "SELECT COUNT(*) FROM Users WHERE Email = @Email",
                Database.P("@Email", email));

            return Convert.ToInt32(count) > 0;
        }

        public static void Register(string fullName, string email, string password)
        {
            Database.Execute(
                @"INSERT INTO Users (FullName, Email, Password) VALUES (@Name, @Email, @Password)",
                Database.P("@Name", fullName),
                Database.P("@Email", email),
                Database.P("@Password", password));
        }

        public static User GetUser(int userId)
        {
            DataTable table = Database.GetTable(
                @"SELECT UserId, FullName, Email, Password, Phone, City, CreatedDate
                  FROM Users WHERE UserId = @Id",
                Database.P("@Id", userId));

            return table.Rows.Count == 0 ? null : ToUser(table.Rows[0]);
        }

        public static void UpdateUser(int userId, string name, string email, string phone, string city)
        {
            Database.Execute(
                @"UPDATE Users SET FullName = @Name, Email = @Email,
                                   Phone = @Phone, City = @City
                  WHERE UserId = @Id",
                Database.P("@Name", name), Database.P("@Email", email),
                Database.P("@Phone", phone), Database.P("@City", city),
                Database.P("@Id", userId));
        }

        private static User ToUser(DataRow row)
        {
            User u = new User();
            u.UserId = Convert.ToInt32(row["UserId"]);
            u.FullName = row["FullName"].ToString();
            u.Email = row["Email"].ToString();
            u.Password = row["Password"].ToString();
            u.Phone = row["Phone"] == DBNull.Value ? "" : row["Phone"].ToString();
            u.City = row["City"] == DBNull.Value ? "" : row["City"].ToString();
            u.CreatedDate = Convert.ToDateTime(row["CreatedDate"]);
            return u;
        }

        // =====================================================
        //  BOOKINGS
        // =====================================================

        /// <summary>
        /// Saves the booking and builds the Booking ID.
        ///
        /// HOW THE BOOKING ID IS MADE:
        /// SQL Server gives every new row an automatic number through the
        /// IDENTITY column BookingId (1, 2, 3 ...). SCOPE_IDENTITY() reads
        /// back the number of the row we just inserted. We then format it
        /// as  TP - year - 4 digits , for example TP-2026-0142.
        /// Because BookingId is unique, the Booking ID can never repeat.
        /// </summary>
        public static string CreateBooking(int userId, int destinationId,
                                           DateTime travelDate, int travelers, decimal total)
        {
            object newId = Database.GetValue(
                @"INSERT INTO Bookings
                      (BookingCode, UserId, DestinationId, TravelDate,
                       NoOfTravelers, TotalAmount, StatusId)
                  VALUES
                      ('PENDING', @UserId, @DestId, @Date, @Travelers, @Total, 1);
                  SELECT CAST(SCOPE_IDENTITY() AS INT);",
                Database.P("@UserId", userId),
                Database.P("@DestId", destinationId),
                Database.P("@Date", travelDate),
                Database.P("@Travelers", travelers),
                Database.P("@Total", total));

            int bookingId = Convert.ToInt32(newId);
            string bookingCode = "TP-" + travelDate.Year + "-" + bookingId.ToString("D4");

            Database.Execute("UPDATE Bookings SET BookingCode = @Code WHERE BookingId = @Id",
                Database.P("@Code", bookingCode),
                Database.P("@Id", bookingId));

            return bookingCode;
        }

        public static List<Booking> GetBookings(int userId)
        {
            return ToBookingList(Database.GetTable(
                @"SELECT  b.BookingId, b.BookingCode, b.UserId, b.DestinationId,
                          d.DestinationName, d.State, b.TravelDate,
                          b.NoOfTravelers, b.TotalAmount, s.StatusName
                  FROM        Bookings      b
                  INNER JOIN  Destinations  d ON b.DestinationId = d.DestinationId
                  INNER JOIN  BookingStatus s ON b.StatusId = s.StatusId
                  WHERE  b.UserId = @UserId
                  ORDER BY b.BookingId DESC",
                Database.P("@UserId", userId)));
        }

        public static Booking GetBookingByCode(string bookingCode)
        {
            List<Booking> list = ToBookingList(Database.GetTable(
                @"SELECT  b.BookingId, b.BookingCode, b.UserId, b.DestinationId,
                          d.DestinationName, d.State, b.TravelDate,
                          b.NoOfTravelers, b.TotalAmount, s.StatusName
                  FROM        Bookings      b
                  INNER JOIN  Destinations  d ON b.DestinationId = d.DestinationId
                  INNER JOIN  BookingStatus s ON b.StatusId = s.StatusId
                  WHERE  b.BookingCode = @Code",
                Database.P("@Code", bookingCode)));

            return list.Count > 0 ? list[0] : null;
        }

        /// <summary>Sets the status to Cancelled (StatusId 3).</summary>
        public static void CancelBooking(int bookingId, int userId)
        {
            Database.Execute(
                "UPDATE Bookings SET StatusId = 3 WHERE BookingId = @Id AND UserId = @UserId",
                Database.P("@Id", bookingId),
                Database.P("@UserId", userId));
        }

        private static List<Booking> ToBookingList(DataTable table)
        {
            List<Booking> list = new List<Booking>();

            foreach (DataRow row in table.Rows)
            {
                Booking b = new Booking();
                b.BookingId = Convert.ToInt32(row["BookingId"]);
                b.BookingCode = row["BookingCode"].ToString();
                b.UserId = Convert.ToInt32(row["UserId"]);
                b.DestinationId = Convert.ToInt32(row["DestinationId"]);
                b.DestinationName = row["DestinationName"].ToString();
                b.State = row["State"].ToString();
                b.TravelDate = Convert.ToDateTime(row["TravelDate"]);
                b.NoOfTravelers = Convert.ToInt32(row["NoOfTravelers"]);
                b.TotalAmount = Convert.ToDecimal(row["TotalAmount"]);
                b.StatusName = row["StatusName"].ToString();
                list.Add(b);
            }

            return list;
        }

        // =====================================================
        //  FAVORITES
        // =====================================================

        public static bool IsFavorite(int userId, int destinationId)
        {
            object count = Database.GetValue(
                "SELECT COUNT(*) FROM Favorites WHERE UserId = @U AND DestinationId = @D",
                Database.P("@U", userId), Database.P("@D", destinationId));

            return Convert.ToInt32(count) > 0;
        }

        public static void AddFavorite(int userId, int destinationId)
        {
            if (!IsFavorite(userId, destinationId))
            {
                Database.Execute(
                    "INSERT INTO Favorites (UserId, DestinationId) VALUES (@U, @D)",
                    Database.P("@U", userId), Database.P("@D", destinationId));
            }
        }

        public static void RemoveFavorite(int userId, int destinationId)
        {
            Database.Execute(
                "DELETE FROM Favorites WHERE UserId = @U AND DestinationId = @D",
                Database.P("@U", userId), Database.P("@D", destinationId));
        }

        public static List<Destination> GetFavorites(int userId)
        {
            return ToDestinationList(Database.GetTable(
                @"SELECT  d.DestinationId, d.DestinationName, c.CategoryName,
                          d.Location, d.State, d.EstimatedBudget,
                          d.Description, d.ImagePath,
                          ISNULL(AVG(CAST(r.Rating AS DECIMAL(3,2))), 0) AS AverageRating,
                          COUNT(r.ReviewId) AS TotalReviews
                  FROM        Favorites    f
                  INNER JOIN  Destinations d ON f.DestinationId = d.DestinationId
                  INNER JOIN  Categories   c ON d.CategoryId = c.CategoryId
                  LEFT  JOIN  Reviews      r ON d.DestinationId = r.DestinationId
                  WHERE  f.UserId = @UserId
                  GROUP BY d.DestinationId, d.DestinationName, c.CategoryName,
                           d.Location, d.State, d.EstimatedBudget,
                           d.Description, d.ImagePath
                  ORDER BY d.DestinationName",
                Database.P("@UserId", userId)));
        }

        // =====================================================
        //  REVIEWS
        // =====================================================

        public static List<Review> GetReviews(int destinationId)
        {
            DataTable table = Database.GetTable(
                @"SELECT  r.ReviewId, r.DestinationId, u.FullName,
                          r.Rating, r.Comment, r.ReviewDate
                  FROM        Reviews r
                  INNER JOIN  Users   u ON r.UserId = u.UserId
                  WHERE  r.DestinationId = @DestId
                  ORDER BY r.ReviewDate DESC",
                Database.P("@DestId", destinationId));

            List<Review> list = new List<Review>();

            foreach (DataRow row in table.Rows)
            {
                Review rv = new Review();
                rv.ReviewId = Convert.ToInt32(row["ReviewId"]);
                rv.DestinationId = Convert.ToInt32(row["DestinationId"]);
                rv.UserName = row["FullName"].ToString();
                rv.Rating = Convert.ToInt32(row["Rating"]);
                rv.Comment = row["Comment"] == DBNull.Value ? "" : row["Comment"].ToString();
                rv.ReviewDate = Convert.ToDateTime(row["ReviewDate"]);
                list.Add(rv);
            }

            return list;
        }

        public static bool HasReviewed(int userId, int destinationId)
        {
            object count = Database.GetValue(
                "SELECT COUNT(*) FROM Reviews WHERE UserId = @U AND DestinationId = @D",
                Database.P("@U", userId), Database.P("@D", destinationId));

            return Convert.ToInt32(count) > 0;
        }

        /// <summary>Adds a new review, or updates the one the user already wrote.</summary>
        public static void SaveReview(int userId, int destinationId, int rating, string comment)
        {
            if (HasReviewed(userId, destinationId))
            {
                Database.Execute(
                    @"UPDATE Reviews SET Rating = @Rating, Comment = @Comment, ReviewDate = GETDATE()
                      WHERE UserId = @U AND DestinationId = @D",
                    Database.P("@Rating", rating), Database.P("@Comment", comment),
                    Database.P("@U", userId), Database.P("@D", destinationId));
            }
            else
            {
                Database.Execute(
                    @"INSERT INTO Reviews (DestinationId, UserId, Rating, Comment)
                      VALUES (@D, @U, @Rating, @Comment)",
                    Database.P("@D", destinationId), Database.P("@U", userId),
                    Database.P("@Rating", rating), Database.P("@Comment", comment));
            }
        }

        // =====================================================
        //  CONTACT MESSAGES
        // =====================================================

        public static void SaveMessage(string name, string email, string message)
        {
            Database.Execute(
                "INSERT INTO ContactMessages (Name, Email, Message) VALUES (@N, @E, @M)",
                Database.P("@N", name), Database.P("@E", email), Database.P("@M", message));
        }
    }
}
