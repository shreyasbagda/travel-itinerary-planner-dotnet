using System;
using System.Web.UI;

namespace TravelPlanner
{
    /// <summary>
    /// Profile page. Reads the logged in user from the Users table and
    /// lets them update their details.
    /// </summary>
    public partial class Profile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // this page needs a login
            if (!Helper.RequireLogin(this))
            {
                return;
            }

            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            User user = TravelData.GetUser(Helper.CurrentUserId);
            if (user == null)
            {
                return;
            }

            litName.Text = user.FullName;
            litEmail.Text = user.Email;
            litMember.Text = user.MemberSince;

            litVName.Text = user.FullName;
            litVEmail.Text = user.Email;
            litVPhone.Text = user.Phone == "" ? "-" : user.Phone;
            litVCity.Text = user.City == "" ? "-" : user.City;

            txtName.Text = user.FullName;
            txtEmail.Text = user.Email;
            txtPhone.Text = user.Phone;
            txtCity.Text = user.City;
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            pnlView.Visible = false;
            pnlEdit.Visible = true;
            lblMessage.Text = "";
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (txtName.Text.Trim() == "" || txtEmail.Text.Trim() == "")
            {
                lblMessage.CssClass = "message message-error";
                lblMessage.Text = "Name and Email cannot be empty.";
                return;
            }

            TravelData.UpdateUser(Helper.CurrentUserId, txtName.Text.Trim(),
                                  txtEmail.Text.Trim(), txtPhone.Text.Trim(),
                                  txtCity.Text.Trim());

            LoadProfile();
            pnlEdit.Visible = false;
            pnlView.Visible = true;

            lblMessage.CssClass = "message message-success";
            lblMessage.Text = "Profile updated successfully.";
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            LoadProfile();
            pnlEdit.Visible = false;
            pnlView.Visible = true;
            lblMessage.Text = "";
        }
    }
}
