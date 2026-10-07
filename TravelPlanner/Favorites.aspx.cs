using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TravelPlanner
{
    /// <summary>Shows the destinations the user saved, and lets them remove one.</summary>
    public partial class Favorites : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Helper.RequireLogin(this))
            {
                return;
            }

            if (!IsPostBack)
            {
                LoadFavorites();
            }
        }

        private void LoadFavorites()
        {
            List<Destination> list = TravelData.GetFavorites(Helper.CurrentUserId);

            rptFavorites.DataSource = list;
            rptFavorites.DataBind();

            pnlEmpty.Visible = (list.Count == 0);
            litCount.Text = list.Count == 1
                ? "1 saved destination"
                : list.Count + " saved destinations";
        }

        /// <summary>Runs when a Remove button inside a card is clicked.</summary>
        protected void rptFavorites_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "RemoveFavorite")
            {
                int destinationId = Convert.ToInt32(e.CommandArgument);
                TravelData.RemoveFavorite(Helper.CurrentUserId, destinationId);

                lblMessage.Text = "Destination removed from your favorites.";
                LoadFavorites();
            }
        }
    }
}
