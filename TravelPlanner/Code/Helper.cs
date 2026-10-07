using System;
using System.Text;
using System.Web;

namespace TravelPlanner
{
    /// <summary>
    /// Small shared helpers: the star rating and the logged in user.
    /// The logged in user is kept in SESSION state, so the website
    /// remembers who you are while you move from page to page.
    /// </summary>
    public static class Helper
    {
        private const string UserIdKey = "UserId";
        private const string UserNameKey = "UserName";

        // ---------- star rating ----------

        /// <summary>Builds 5 star icons, filled up to the rating.</summary>
        public static string BuildStars(decimal rating)
        {
            StringBuilder stars = new StringBuilder();

            for (int i = 1; i <= 5; i++)
            {
                if (rating >= i)
                {
                    stars.Append("<i class=\"bi bi-star-fill\"></i>");      // full star
                }
                else if (rating >= i - 0.5m)
                {
                    stars.Append("<i class=\"bi bi-star-half\"></i>");      // half star
                }
                else
                {
                    stars.Append("<i class=\"bi bi-star\"></i>");           // empty star
                }
            }

            return stars.ToString();
        }

        /// <summary>Same thing, for use inside a Repeater with Eval().</summary>
        public static string Stars(object rating)
        {
            return BuildStars(Convert.ToDecimal(rating));
        }

        // ---------- session state ----------

        /// <summary>Called after a successful login.</summary>
        public static void SignIn(User user)
        {
            HttpContext.Current.Session[UserIdKey] = user.UserId;
            HttpContext.Current.Session[UserNameKey] = user.GetDisplayName();
        }

        public static void SignOut()
        {
            HttpContext.Current.Session.Clear();
            HttpContext.Current.Session.Abandon();
        }

        public static bool IsLoggedIn
        {
            get { return HttpContext.Current.Session[UserIdKey] != null; }
        }

        /// <summary>UserId of the person who is logged in, or 0.</summary>
        public static int CurrentUserId
        {
            get
            {
                object value = HttpContext.Current.Session[UserIdKey];
                return value == null ? 0 : Convert.ToInt32(value);
            }
        }

        public static string CurrentUserName
        {
            get
            {
                object value = HttpContext.Current.Session[UserNameKey];
                return value == null ? "" : value.ToString();
            }
        }

        /// <summary>
        /// Used by pages that need a login. Sends the visitor to the
        /// Login page and remembers where they wanted to go.
        /// </summary>
        public static bool RequireLogin(System.Web.UI.Page page)
        {
            if (IsLoggedIn)
            {
                return true;
            }

            string back = HttpUtility.UrlEncode(page.Request.Url.PathAndQuery);
            page.Response.Redirect("Login.aspx?returnUrl=" + back);
            return false;
        }
    }
}
