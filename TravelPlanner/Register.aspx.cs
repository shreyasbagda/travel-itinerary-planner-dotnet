using System;
using System.Web.UI;

namespace TravelPlanner
{
    /// <summary>Registration page - saves a new row into the Users table.</summary>
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            // --- all checking is done here in C#, no JavaScript is used ---
            if (name == "" || email == "" || password == "" || confirmPassword == "")
            {
                ShowError("Please fill in all the fields.");
                return;
            }

            if (!email.Contains("@") || !email.Contains("."))
            {
                ShowError("Please enter a valid email address.");
                return;
            }

            if (password.Length < 6)
            {
                ShowError("Password must be at least 6 characters long.");
                return;
            }

            if (password != confirmPassword)
            {
                ShowError("Password and Confirm Password do not match.");
                return;
            }

            if (TravelData.EmailExists(email))
            {
                ShowError("This email is already registered. Please login instead.");
                return;
            }

            TravelData.Register(name, email, password);

            // log the new user in straight away
            User user = TravelData.Login(email, password);
            Helper.SignIn(user);
            Response.Redirect("Default.aspx");
        }

        private void ShowError(string message)
        {
            lblMessage.CssClass = "message message-error";
            lblMessage.Text = message;
        }
    }
}
