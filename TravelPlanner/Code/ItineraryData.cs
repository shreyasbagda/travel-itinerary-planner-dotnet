using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

namespace TravelPlanner
{
    public static class ItineraryData
    {
        public static ItineraryPlan GetPlan(string code, int userId)
        {
            // A user can read only their own saved plan.
            Booking trip = TravelData.GetBookingByCode(code);
            if (trip == null || trip.UserId != userId) return null;
            object budget = Database.GetValue("SELECT PlannedBudget FROM Bookings WHERE BookingId=@Id AND UserId=@User",
                Database.P("@Id", trip.BookingId), Database.P("@User", userId));
            List<ItineraryDay> days = new List<ItineraryDay>();
            DataTable rows = Database.GetTable(@"SELECT DayNumber, Morning, Afternoon, Evening, EstimatedCost
                FROM ItineraryDays WHERE BookingId=@Id ORDER BY DayNumber", Database.P("@Id", trip.BookingId));
            foreach (DataRow row in rows.Rows)
            {
                days.Add(new ItineraryDay {
                    DayNumber = Convert.ToInt32(row["DayNumber"]), Morning = row["Morning"].ToString(),
                    Afternoon = row["Afternoon"].ToString(), Evening = row["Evening"].ToString(),
                    EstimatedCost = Convert.ToDecimal(row["EstimatedCost"])
                });
            }
            return new ItineraryPlan { Trip = trip, Days = days,
                PlannedBudget = budget == null || budget == DBNull.Value ? (decimal?)null : Convert.ToDecimal(budget) };
        }

        public static string Save(int userId, int destinationId, DateTime date, int travelers,
                                  decimal budget, int dayCount)
        {
            Destination destination = TravelData.GetDestination(destinationId);
            if (userId <= 0 || destination == null)
                throw new ArgumentException("Please sign in and select a valid destination.");
            List<ItineraryDay> days = Itinerary.CreateQuote(destination.DestinationName, dayCount, travelers, budget).Days;
            string error = Itinerary.Validate(date, travelers, budget, days);
            if (error != "") throw new ArgumentException(error);

            using (SqlConnection connection = new SqlConnection(Database.ConnectionString))
            {
                connection.Open();
                // Either the trip and ALL its days are saved, or none are saved.
                using (SqlTransaction transaction = connection.BeginTransaction())
                {
                    try
                    {
                        int bookingId;
                        using (SqlCommand command = new SqlCommand(@"INSERT INTO Bookings
                            (BookingCode, UserId, DestinationId, TravelDate, NoOfTravelers, TotalAmount, StatusId, PlannedBudget)
                            VALUES (@Code,@User,@Destination,@Date,@Travelers,@Total,1,@Budget);
                            SELECT CAST(SCOPE_IDENTITY() AS INT);", connection, transaction))
                        {
                            command.Parameters.AddRange(new[] {
                                Database.P("@Code", Guid.NewGuid().ToString("N")), Database.P("@User", userId),
                                Database.P("@Destination", destinationId), Database.P("@Date", date.Date),
                                Database.P("@Travelers", travelers), Database.P("@Total", Itinerary.CalculateTotal(days, travelers)),
                                Database.P("@Budget", budget) });
                            bookingId = Convert.ToInt32(command.ExecuteScalar());
                        }
                        string code = "TP-" + date.Year + "-" + bookingId.ToString("D4");
                        using (SqlCommand command = new SqlCommand("UPDATE Bookings SET BookingCode=@Code WHERE BookingId=@Id", connection, transaction))
                        {
                            command.Parameters.AddWithValue("@Code", code);
                            command.Parameters.AddWithValue("@Id", bookingId);
                            command.ExecuteNonQuery();
                        }
                        foreach (ItineraryDay day in days)
                        {
                            using (SqlCommand command = new SqlCommand(@"INSERT INTO ItineraryDays
                                (BookingId, DayNumber, Morning, Afternoon, Evening, EstimatedCost)
                                VALUES (@Id,@Day,@Morning,@Afternoon,@Evening,@Cost)", connection, transaction))
                            {
                                command.Parameters.AddRange(new[] {
                                    Database.P("@Id", bookingId), Database.P("@Day", day.DayNumber),
                                    Database.P("@Morning", day.Morning.Trim()), Database.P("@Afternoon", day.Afternoon.Trim()),
                                    Database.P("@Evening", day.Evening.Trim()), Database.P("@Cost", day.EstimatedCost) });
                                command.ExecuteNonQuery();
                            }
                        }
                        transaction.Commit();
                        return code;
                    }
                    catch { transaction.Rollback(); throw; }
                }
            }
        }
    }
}
