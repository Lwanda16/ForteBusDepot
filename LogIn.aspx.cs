using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace TechGurusGroup13
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Logout requested
            if (Request.QueryString["logout"] == "1")
            {
                Session.Clear();
                Session.Abandon();

                Response.Redirect("~/Login.aspx");
                return;
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            lblError.Text = "";

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            // ── VALIDATORS ────────────────────────────────────────

            if (username == "")
            {
                lblError.Text = "⚠️ Username is required.";
                return;
            }

            if (username.Length < 4)
            {
                lblError.Text =
                    "⚠️ Username must be at least 4 characters.";
                return;
            }

            if (password == "")
            {
                lblError.Text = "⚠️ Password is required.";
                return;
            }

            if (password.Length < 6)
            {
                lblError.Text =
                    "⚠️ Password must be at least 6 characters.";
                return;
            }

            // ── CHECK DATABASE ────────────────────────────────────
            DataTable dt = DBHelper.GetData(
    @"SELECT UserID, FullName, Role, IsActive
      FROM   Users
      WHERE  Username = @Username
      AND    PasswordHash COLLATE Latin1_General_CS_AS
                        = @Password",
    new SqlParameter[]
            {
        new SqlParameter("@Username", username),
        new SqlParameter("@Password", password),
            });

            if (dt.Rows.Count == 0)
            {
                lblError.Text =
                    "⚠️ Incorrect username or password. " +
                    "Please try again.";
                return;
            }

            if (dt.Rows[0]["IsActive"].ToString() == "False")
            {
                lblError.Text =
                    "⚠️ Your account has been deactivated. " +
                    "Please contact the System Administrator.";
                return;
            }

            string dbRole = dt.Rows[0]["Role"].ToString();
            string fullName = dt.Rows[0]["FullName"].ToString();

            if (dbRole == "admin")
            {
                string chosen = ddlAdminRole.SelectedValue;
                Session["Role"] = chosen;
                Session["Username"] = fullName;
                Session["IsAdmin"] = true;

                if (chosen == "admin")
                    Response.Redirect("~/Dashboard.aspx");
                else if (chosen == "driver")
                    Response.Redirect("~/DriverPortal.aspx");
                else
                    Response.Redirect("~/PassengerPortal.aspx");
                return;
            }

            if (dbRole == "driver")
            {
                Session["Role"] = "driver";
                Session["Username"] = fullName;
                Session["IsAdmin"] = false;
                Response.Redirect("~/DriverPortal.aspx");
                return;
            }

            if (dbRole == "passenger")
            {
                Session["Role"] = "passenger";
                Session["Username"] = fullName;
                Session["IsAdmin"] = false;
                Response.Redirect("~/PassengerPortal.aspx");
                return;
            }

            lblError.Text =
                "⚠️ Unknown role. Please contact the administrator.";
        }
    }
}