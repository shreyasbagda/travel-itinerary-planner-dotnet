using System;
using System.Collections.Generic;
using System.Web.UI;

namespace TravelPlanner
{
    /// <summary>
    /// Destinations page with a working search box and working
    /// category buttons. Both are kept in the address bar
    /// (?search=goa&cat=1) so the page can be bookmarked and refreshed.
    /// </summary>
    public partial class Destinations : Page
    {
        // what the visitor is searching / filtering by right now
        private string Search
        {
            get { return Request.QueryString["search"] ?? ""; }
        }

        private int CategoryId
        {
            get
            {
                int id;
                return int.TryParse(Request.QueryString["cat"], out id) ? id : 0;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtSearch.Text = Search;

                rptCategories.DataSource = TravelData.GetCategories();
                rptCategories.DataBind();

                LoadDestinations();
            }
        }

        private void LoadDestinations()
        {
            List<Destination> list = TravelData.GetDestinations(Search, CategoryId);

            rptDestinations.DataSource = list;
            rptDestinations.DataBind();

            pnlEmpty.Visible = (list.Count == 0);

            if (list.Count == 0)
            {
                litCount.Text = "";
            }
            else if (list.Count == 1)
            {
                litCount.Text = "1 destination found";
            }
            else
            {
                litCount.Text = list.Count + " destinations found";
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            // reload the page with the typed text in the address bar
            Response.Redirect("Destinations.aspx?search=" +
                              Server.UrlEncode(txtSearch.Text.Trim()) +
                              "&cat=" + CategoryId);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Response.Redirect("Destinations.aspx");
        }

        /// <summary>Link for one category button, keeping the search text.</summary>
        protected string ChipUrl(object categoryId)
        {
            return "Destinations.aspx?search=" + Server.UrlEncode(Search) +
                   "&cat=" + categoryId;
        }

        /// <summary>Marks the category the visitor is currently looking at.</summary>
        protected string ChipClass(object categoryId)
        {
            int id = Convert.ToInt32(categoryId);
            return id == CategoryId ? "filter-chip selected" : "filter-chip";
        }
    }
}
