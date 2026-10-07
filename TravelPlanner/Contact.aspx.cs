using System;
using System.Web.UI;

namespace TravelPlanner
{
    /// <summary>
    /// Contact page with a simple message form.
    /// </summary>
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        /// <summary>
        /// Checks the three boxes and saves the message into the
        /// ContactMessages table.
        /// </summary>
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string message = txtMessage.Text.Trim();

            if (name == "" || email == "" || message == "")
            {
                lblMessage.CssClass = "message message-error";
                lblMessage.Text = "Please fill in all the fields.";
                return;
            }

            if (!email.Contains("@"))
            {
                lblMessage.CssClass = "message message-error";
                lblMessage.Text = "Please enter a valid email address.";
                return;
            }

            // save the message into the ContactMessages table
            TravelData.SaveMessage(name, email, message);

            lblMessage.CssClass = "message message-success";
            lblMessage.Text = "Thank you! Your message has been sent.";

            txtName.Text = "";
            txtEmail.Text = "";
            txtMessage.Text = "";
        }
    }
}
