using System;
using System.Web.UI;

namespace TravelPlanner
{
    /// <summary>Home page. Shows the destinations read from the database.</summary>
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // bind the cards to the rows that come back from the database
                rptDestinations.DataSource = TravelData.GetPopularDestinations();
                rptDestinations.DataBind();
            }
        }

        /// <summary>
        /// Takes whatever was typed and opens the Destinations page with it,
        /// so the search box on the home page really searches.
        /// </summary>
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string search = txtSearch.Text.Trim();
            Response.Redirect("Destinations.aspx?search=" + Server.UrlEncode(search));
        }
    }
}
