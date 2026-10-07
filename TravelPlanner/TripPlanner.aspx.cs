using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TravelPlanner
{
    /// <summary>
    /// Trip planning page. The destination list comes from the database and
    /// the budget is recalculated every time the destination or the number
    /// of travelers changes.
    /// </summary>
    public partial class TripPlanner : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // you must be logged in to book a trip
            if (!Helper.RequireLogin(this))
            {
                return;
            }

            if (!IsPostBack)
            {
                LoadDestinations();
                txtTravelDate.Text = DateTime.Today.AddDays(7).ToString("yyyy-MM-dd");
                UpdateSummary();
            }
        }

        /// <summary>Fills the dropdown from the Destinations table.</summary>
        private void LoadDestinations()
        {
            List<Destination> list = TravelData.GetDestinations("", 0);

            ddlDestination.Items.Clear();
            foreach (Destination d in list)
            {
                // the text is what the user sees, the value is the DestinationId
                ddlDestination.Items.Add(new ListItem(
                    d.DestinationName + ", " + d.State,
                    d.DestinationId.ToString()));
            }

            // if we came from a destination page, select that destination
            string id = Request.QueryString["id"];
            if (!string.IsNullOrEmpty(id) && ddlDestination.Items.FindByValue(id) != null)
            {
                ddlDestination.SelectedValue = id;
            }
        }

        /// <summary>Runs when the destination or the traveler count changes.</summary>
        protected void Trip_Changed(object sender, EventArgs e)
        {
            UpdateSummary();
        }

        /// <summary>Works out the budget and writes it into the summary panel.</summary>
        private void UpdateSummary()
        {
            Destination d = TravelData.GetDestination(SelectedDestinationId);
            if (d == null)
            {
                return;
            }

            int travelers = Convert.ToInt32(ddlTravelers.SelectedValue);
            decimal total = d.EstimatedBudget * travelers;

            litDestination.Text = d.DestinationName;
            litPerPerson.Text = "₹" + d.EstimatedBudget.ToString("N0");
            litTravelers.Text = travelers.ToString();
            litTotal.Text = "₹" + total.ToString("N0");
        }

        private int SelectedDestinationId
        {
            get { return Convert.ToInt32(ddlDestination.SelectedValue); }
        }

        protected void btnConfirmTrip_Click(object sender, EventArgs e)
        {
            // ---- checking, done here in C# ----
            if (txtTravelDate.Text.Trim() == "")
            {
                lblMessage.Text = "Please select a travel date.";
                return;
            }

            DateTime travelDate;
            if (!DateTime.TryParse(txtTravelDate.Text, out travelDate))
            {
                lblMessage.Text = "Please enter a valid travel date.";
                return;
            }

            if (travelDate.Date < DateTime.Today)
            {
                lblMessage.Text = "The travel date cannot be in the past.";
                return;
            }

            Destination d = TravelData.GetDestination(SelectedDestinationId);
            int travelers = Convert.ToInt32(ddlTravelers.SelectedValue);
            decimal total = d.EstimatedBudget * travelers;

            // save the booking - this also builds the Booking ID
            string bookingCode = TravelData.CreateBooking(
                Helper.CurrentUserId, d.DestinationId, travelDate, travelers, total);

            Response.Redirect("BookingConfirmation.aspx?code=" + bookingCode);
        }
    }
}
