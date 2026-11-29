using System;
using System.Collections.Generic;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TravelPlanner
{
    public partial class TripPlanner : Page
    {
        protected void Page_Init(object sender, EventArgs e) { ViewStateUserKey = Session.SessionID; }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Helper.RequireLogin(this)) return;
            lblMessage.Text = "";
            if (!IsPostBack)
            {
                foreach (Destination d in TravelData.GetDestinations("", 0))
                    ddlDestination.Items.Add(new ListItem(d.DestinationName + ", " + d.State, d.DestinationId.ToString()));
                string id = Request.QueryString["id"];
                if (id != null && ddlDestination.Items.FindByValue(id) != null) ddlDestination.SelectedValue = id;
                txtTravelDate.Text = DateTime.Today.AddDays(7).ToString("yyyy-MM-dd");
            }
        }

        // The user enters trip details only. Places and prices come from Itinerary.cs.
        private bool ReadSettings(out Destination destination, out DateTime date, out int travelers, out int count, out decimal budget)
        {
            destination = null; date = DateTime.MinValue; travelers = 0; count = 0; budget = 0;
            int id;
            if (!int.TryParse(ddlDestination.SelectedValue, out id) || (destination = TravelData.GetDestination(id)) == null)
                return ShowError("Please select an available destination.");
            if (!DateTime.TryParseExact(txtTravelDate.Text, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out date)
                || date.Date < DateTime.Today || date.Date > DateTime.Today.AddYears(1))
                return ShowError("Choose a start date from today to one year from today.");
            if (!int.TryParse(ddlTravelers.SelectedValue, out travelers) || travelers < 1 || travelers > 6)
                return ShowError("Choose between 1 and 6 travelers.");
            if (!int.TryParse(ddlDays.SelectedValue, out count) || count < 1 || count > 7)
                return ShowError("Choose between 1 and 7 days.");
            if (!decimal.TryParse(txtBudget.Text.Trim(), NumberStyles.AllowDecimalPoint, CultureInfo.InvariantCulture, out budget)
                || budget <= 0 || budget > 10000000 || decimal.Round(budget, 2) != budget)
                return ShowError("Enter a total group budget from Rs. 0.01 to Rs. 1,00,00,000 using at most two decimal places (no commas).");
            return true;
        }

        protected void btnGenerate_Click(object sender, EventArgs e) { ProcessPlan(false); }
        protected void btnSave_Click(object sender, EventArgs e) { ProcessPlan(true); }
        protected void Settings_Changed(object sender, EventArgs e)
        {
            // Once a plan is visible, changing a trip setting refreshes the estimate.
            if (pnlItinerary.Visible) ProcessPlan(false);
        }

        private void ProcessPlan(bool save)
        {
            if (!Helper.RequireLogin(this)) return;
            Destination destination; DateTime date; int travelers, count; decimal budget;
            if (!ReadSettings(out destination, out date, out travelers, out count, out budget))
            {
                pnlSummary.Visible = false; pnlStart.Visible = true; pnlItinerary.Visible = false;
                return;
            }

            ItineraryQuote quote;
            try { quote = Itinerary.CreateQuote(destination.DestinationName, count, travelers, budget); }
            catch (ArgumentException ex)
            {
                ShowError(ex.Message);
                pnlSummary.Visible = false; pnlStart.Visible = true; pnlItinerary.Visible = false;
                return;
            }
            rptDays.DataSource = quote.Days; rptDays.DataBind();
            pnlItinerary.Visible = true;
            ShowSummary(destination, date, travelers, budget, quote);
            if (save)
            {
                string error = Itinerary.Validate(date, travelers, budget, quote.Days);
                if (error != "") { ShowError(error); return; }
                // The data method rebuilds fixed places and rates again; browser prices are never accepted.
                string code = ItineraryData.Save(Helper.CurrentUserId, destination.DestinationId, date, travelers, budget, count);
                Response.Redirect("BookingConfirmation.aspx?code=" + Server.UrlEncode(code));
            }
        }

        private void ShowSummary(Destination destination, DateTime date, int travelers, decimal budget, ItineraryQuote quote)
        {
            litDestination.Text = destination.DestinationName;
            litDates.Text = date.ToString("dd MMM yyyy") + " - " + date.AddDays(quote.Days.Count - 1).ToString("dd MMM yyyy");
            litTravelers.Text = travelers.ToString(); litLevel.Text = quote.BudgetLevel;
            litBudget.Text = Money(budget); litTotal.Text = Money(quote.Total);
            bool affordable = quote.Total <= budget;
            btnSave.Enabled = affordable;
            lblBudgetStatus.CssClass = affordable ? "budget-status budget-within" : "budget-status budget-over";
            lblBudgetStatus.Text = affordable
                ? "Within budget - " + Money(budget - quote.Total) + " remaining."
                : "Minimum estimate: " + Money(quote.MinimumTotal) + ". Your budget is short by " + Money(quote.Total - budget)
                    + ". Increase it, reduce the days or choose fewer travelers before saving.";
            pnlSummary.Visible = true; pnlStart.Visible = false;
        }

        private bool ShowError(string message) { lblMessage.Text = Server.HtmlEncode(message); return false; }
        private string Money(decimal amount) { return "Rs. " + amount.ToString("N2", CultureInfo.GetCultureInfo("en-IN")); }
    }
}
