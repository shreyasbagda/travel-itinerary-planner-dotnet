using System;
using System.Collections.Generic;
using System.Web.UI;

namespace TravelPlanner
{
    /// <summary>
    /// Shows one destination, its reviews and its average star rating.
    /// Which destination to show comes from the address bar:
    /// DestinationDetails.aspx?id=4
    /// </summary>
    public partial class DestinationDetails : Page
    {
        /// <summary>The destination being viewed (1 if nothing was passed).</summary>
        private int DestinationId
        {
            get
            {
                int id;
                if (int.TryParse(Request.QueryString["id"], out id) && id > 0)
                {
                    return id;
                }
                return 1;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDestination();
                LoadReviews();
            }
        }

        private void LoadDestination()
        {
            Destination d = TravelData.GetDestination(DestinationId);

            if (d == null)
            {
                Response.Redirect("Destinations.aspx");
                return;
            }

            litCrumb.Text = d.DestinationName;
            litName.Text = d.DestinationName;
            litLocation.Text = d.FullLocation + ", India";
            litDescription.Text = d.Description;
            litBudget.Text = d.PriceText;

            imgDestination.ImageUrl = d.ImagePath;
            imgDestination.AlternateText = d.DestinationName;

            litStars.Text = Helper.BuildStars(d.AverageRating);
            litScore.Text = d.RatingText;
            litCount.Text = d.ReviewCountText;

            // the favourite button changes depending on what is saved already
            UpdateFavoriteButton();
        }

        private void UpdateFavoriteButton()
        {
            if (Helper.IsLoggedIn && TravelData.IsFavorite(Helper.CurrentUserId, DestinationId))
            {
                btnFavorite.Text = "Remove from Favorites";
                btnFavorite.CssClass = "btn btn-danger-outline";
            }
            else
            {
                btnFavorite.Text = "Add to Favorites";
                btnFavorite.CssClass = "btn btn-outline";
            }
        }

        private void LoadReviews()
        {
            List<Review> reviews = TravelData.GetReviews(DestinationId);

            rptReviews.DataSource = reviews;
            rptReviews.DataBind();

            pnlNoReviews.Visible = (reviews.Count == 0);
            litReviewSummary.Text = reviews.Count == 0
                ? "No reviews yet for this destination."
                : "What other travellers said about this place.";

            // only a logged in visitor can write a review
            pnlReviewForm.Visible = Helper.IsLoggedIn;
            pnlReviewLogin.Visible = !Helper.IsLoggedIn;
        }

        protected void btnPlanTrip_Click(object sender, EventArgs e)
        {
            Response.Redirect("TripPlanner.aspx?id=" + DestinationId);
        }

        /// <summary>Adds the destination to Favorites, or removes it if it is already there.</summary>
        protected void btnFavorite_Click(object sender, EventArgs e)
        {
            if (!Helper.RequireLogin(this))
            {
                return;
            }

            if (TravelData.IsFavorite(Helper.CurrentUserId, DestinationId))
            {
                TravelData.RemoveFavorite(Helper.CurrentUserId, DestinationId);
                lblMessage.Text = "Removed from your favorites.";
            }
            else
            {
                TravelData.AddFavorite(Helper.CurrentUserId, DestinationId);
                lblMessage.Text = "Added to your favorites.";
            }

            LoadDestination();
            LoadReviews();
        }

        protected void btnReview_Click(object sender, EventArgs e)
        {
            if (!Helper.RequireLogin(this))
            {
                return;
            }

            string comment = txtComment.Text.Trim();

            if (comment == "")
            {
                lblReviewMessage.Text = "Please write a short comment with your rating.";
                return;
            }

            int rating = Convert.ToInt32(ddlRating.SelectedValue);
            TravelData.SaveReview(Helper.CurrentUserId, DestinationId, rating, comment);

            txtComment.Text = "";
            lblReviewMessage.CssClass = "message message-success";
            lblReviewMessage.Text = "Thank you! Your review has been saved.";

            // reload so the new average rating shows straight away
            LoadDestination();
            LoadReviews();
        }
    }
}
