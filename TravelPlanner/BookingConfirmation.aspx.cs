using System;
using System.Web.UI;

namespace TravelPlanner
{
    /// <summary>
    /// Shows the booking that was just saved. The Booking ID is read back
    /// from the Bookings table using the code in the address bar.
    /// </summary>
    public partial class BookingConfirmation : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Helper.RequireLogin(this))
            {
                return;
            }

            if (!IsPostBack)
            {
                string code = Request.QueryString["code"];

                if (string.IsNullOrEmpty(code))
                {
                    Response.Redirect("MyTrips.aspx");
                    return;
                }

                Booking booking = TravelData.GetBookingByCode(code);

                if (booking == null)
                {
                    Response.Redirect("MyTrips.aspx");
                    return;
                }

                lblBookingId.Text = booking.BookingCode;
                lblDestination.Text = booking.DestinationName + ", " + booking.State;
                lblTravelDate.Text = booking.TravelDate.ToString("dd MMMM yyyy");
                lblTravelers.Text = booking.NoOfTravelers.ToString();
                lblTotal.Text = booking.AmountText;
            }
        }

        protected void btnMyTrips_Click(object sender, EventArgs e)
        {
            Response.Redirect("MyTrips.aspx");
        }
    }
}
