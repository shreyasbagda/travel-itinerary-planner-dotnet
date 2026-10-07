using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TravelPlanner
{
    /// <summary>Lists every booking of the logged in user and lets them cancel one.</summary>
    public partial class MyTrips : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Helper.RequireLogin(this))
            {
                return;
            }

            if (!IsPostBack)
            {
                LoadTrips();
            }
        }

        private void LoadTrips()
        {
            List<Booking> trips = TravelData.GetBookings(Helper.CurrentUserId);

            rptTrips.DataSource = trips;
            rptTrips.DataBind();

            pnlTable.Visible = (trips.Count > 0);
            pnlEmpty.Visible = (trips.Count == 0);
        }

        /// <summary>Runs when the Cancel button inside a row is clicked.</summary>
        protected void rptTrips_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "CancelTrip")
            {
                int bookingId = Convert.ToInt32(e.CommandArgument);
                TravelData.CancelBooking(bookingId, Helper.CurrentUserId);

                lblMessage.Text = "Your booking has been cancelled.";
                LoadTrips();
            }
        }
    }
}
