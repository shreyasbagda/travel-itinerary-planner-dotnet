using System;
using System.Web.UI;

namespace TravelPlanner
{
    /// <summary>Login page - checks the email and password against the Users table.</summary>
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // already logged in? go straight to the home page
            if (!IsPostBack && Helper.IsLoggedIn)
            {
                Response.Redirect("Default.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            // --- checking is done here in C#, on the server ---
            if (email == "" || password == "")
            {
                lblMessage.Text = "Please enter both email and password.";
                return;
            }

            if (!email.Contains("@"))
            {
                lblMessage.Text = "Please enter a valid email address.";
                return;
            }

            User user = TravelData.Login(email, password);

            if (user == null)
            {
                lblMessage.Text = "Wrong email or password. Please try again.";
                return;
            }

            // remember the user in Session state
            Helper.SignIn(user);

            // if the visitor was sent here from another page, go back to it
            string back = Request.QueryString["returnUrl"];
            Response.Redirect(string.IsNullOrEmpty(back) ? "Default.aspx" : back);
        }
    }
}
