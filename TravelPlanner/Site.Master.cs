using System;
using System.IO;
using System.Web.UI;

namespace TravelPlanner
{
    /// <summary>
    /// Master page. Holds the navbar and the footer so every page looks
    /// the same, and shows who is logged in.
    /// </summary>
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Session state tells us whether somebody is logged in
            if (Helper.IsLoggedIn)
            {
                phGuest.Visible = false;
                phUser.Visible = true;
                litUserName.Text = Helper.CurrentUserName;
            }
            else
            {
                phGuest.Visible = true;
                phUser.Visible = false;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Helper.SignOut();
            Response.Redirect("Default.aspx");
        }

        /// <summary>
        /// Returns "active" when the given page is the page that is open now,
        /// so the navbar can highlight the current menu item in blue.
        /// </summary>
        public string ActiveLink(string pageName)
        {
            string currentPage = Path.GetFileName(Request.Path);

            if (string.Equals(currentPage, pageName, StringComparison.OrdinalIgnoreCase))
            {
                return "active";
            }

            return "";
        }
    }
}
