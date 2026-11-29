using System;
using System.Globalization;
using System.Web.UI;
namespace TravelPlanner
{
    public partial class BookingConfirmation : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Helper.RequireLogin(this)) return;
            if (!IsPostBack)
            {
                ItineraryPlan plan = ItineraryData.GetPlan(Request.QueryString["code"] ?? "", Helper.CurrentUserId);
                if (plan == null) { Response.Redirect("MyTrips.aspx"); return; }
                Booking trip = plan.Trip;
                Destination destination = TravelData.GetDestination(trip.DestinationId);
                imgDestination.ImageUrl = destination.ImagePath;
                imgDestination.AlternateText = destination.DestinationName;
                litDestination.Text = trip.DestinationName;
                litDates.Text = trip.TravelDate.ToString("dd MMM yyyy") + " - " + trip.EndDate.ToString("dd MMM yyyy");
                litTravelers.Text = trip.NoOfTravelers.ToString();
                lblStatus.Text = trip.StatusName; lblStatus.CssClass = trip.StatusCss;
                litTotal.Text = Money(trip.TotalAmount);
                litBudget.Text = plan.PlannedBudget.HasValue ? Money(plan.PlannedBudget.Value) : "Not set";
                if (plan.PlannedBudget.HasValue)
                {
                    decimal remaining = plan.PlannedBudget.Value - trip.TotalAmount;
                    lblBudgetStatus.Text = remaining >= 0 ? "Within budget - " + Money(remaining) + " remaining." : "Over budget by " + Money(-remaining) + ".";
                    lblBudgetStatus.CssClass = remaining >= 0 ? "budget-status budget-within" : "budget-status budget-over";
                    if (plan.Days.Exists(day => day.EstimatedCost == 0)) lblBudgetStatus.Text += " Check days with zero estimated cost.";
                }
                rptDays.DataSource = plan.Days; rptDays.DataBind();
                pnlLegacy.Visible = plan.Days.Count == 0;
            }
        }
        private string Money(decimal amount) { return "Rs. " + amount.ToString("N2", CultureInfo.GetCultureInfo("en-IN")); }
    }
}
