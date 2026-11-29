using System;

namespace TravelPlanner
{
    /// <summary>
    /// Base class. User inherits from it.
    /// This is the INHERITANCE part of the project.
    /// </summary>
    public abstract class Person
    {
        public string FullName { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string City { get; set; }

        /// <summary>Child classes can change how the name is shown.</summary>
        public virtual string GetDisplayName()
        {
            return FullName;
        }
    }

    /// <summary>A registered user of the website.</summary>
    public class User : Person
    {
        public int UserId { get; set; }
        public string Password { get; set; }
        public DateTime CreatedDate { get; set; }

        // POLYMORPHISM - this version of the method replaces the one above
        public override string GetDisplayName()
        {
            if (string.IsNullOrEmpty(FullName))
            {
                return "Guest";
            }

            // show only the first name in the navbar
            string[] parts = FullName.Split(' ');
            return parts[0];
        }

        public string MemberSince
        {
            get { return CreatedDate.ToString("MMMM yyyy"); }
        }
    }

    /// <summary>One place the user can travel to.</summary>
    public class Destination
    {
        public int DestinationId { get; set; }
        public string DestinationName { get; set; }
        public string CategoryName { get; set; }
        public string Location { get; set; }
        public string State { get; set; }
        public decimal EstimatedBudget { get; set; }
        public string Description { get; set; }
        public string ImagePath { get; set; }

        // These two are calculated from the Reviews table
        public decimal AverageRating { get; set; }
        public int TotalReviews { get; set; }

        /// <summary>"Goa, India" - used under the destination name.</summary>
        public string FullLocation
        {
            get { return Location + ", " + State; }
        }

        /// <summary>"Rs.18,000 / person" - used on the cards.</summary>
        public string PriceText
        {
            get { return "₹" + EstimatedBudget.ToString("N0") + " / person"; }
        }

        public string RatingText
        {
            get { return TotalReviews == 0 ? "New" : AverageRating.ToString("0.0"); }
        }

        public string ReviewCountText
        {
            get
            {
                if (TotalReviews == 0) return "No reviews yet";
                if (TotalReviews == 1) return "1 review";
                return TotalReviews + " reviews";
            }
        }
    }

    /// <summary>A trip booked by a user.</summary>
    public class Booking
    {
        public int BookingId { get; set; }
        public string BookingCode { get; set; }
        public int UserId { get; set; }
        public int DestinationId { get; set; }
        public string DestinationName { get; set; }
        public string State { get; set; }
        public DateTime TravelDate { get; set; }
        public int NoOfTravelers { get; set; }
        public decimal TotalAmount { get; set; }
        public string StatusName { get; set; }
        public int DayCount { get; set; }
        public DateTime EndDate { get { return TravelDate.Date.AddDays(Math.Max(1, DayCount) - 1); } }
        public string TravelDatesText { get { return TravelDate.ToString("dd MMM yyyy") + " - " + EndDate.ToString("dd MMM yyyy"); } }

        public string TravelDateText
        {
            get { return TravelDate.ToString("dd MMM yyyy"); }
        }

        public string AmountText
        {
            get { return "₹" + TotalAmount.ToString("N2"); }
        }

        /// <summary>CSS class so the status shows in the right colour.</summary>
        public string StatusCss
        {
            get
            {
                if (StatusName == "Ongoing") return "badge badge-ongoing";
                if (StatusName == "Completed") return "badge badge-completed";
                if (StatusName == "Cancelled") return "badge badge-cancelled";
                return "badge badge-upcoming";
            }
        }
    }

    /// <summary>A star rating with a comment.</summary>
    public class Review
    {
        public int ReviewId { get; set; }
        public int DestinationId { get; set; }
        public string UserName { get; set; }
        public int Rating { get; set; }
        public string Comment { get; set; }
        public DateTime ReviewDate { get; set; }

        public string ReviewDateText
        {
            get { return ReviewDate.ToString("dd MMM yyyy"); }
        }

        /// <summary>Returns the stars as text, e.g. 4 filled and 1 empty.</summary>
        public string StarsHtml
        {
            get { return Helper.BuildStars(Rating); }
        }
    }
}
