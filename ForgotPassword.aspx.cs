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
    public partial class ForgotPassword
        : System.Web.UI.Page
    {
        protected void Page_Load(
            object sender, EventArgs e)
        {
        }

        // ── STEP 1: FIND THE ACCOUNT ──────────────────────
        protected void btnFind_Click(object sender, EventArgs e)
        {
            lblFindError.Text = "";

            string username = txtUser.Text.Trim();
            string idnum = txtID.Text.Trim();

            if (username == "")
            {
                lblFindError.Text =
                    "⚠️ Username is required.";
                return;
            }

            if (idnum == "")
            {
                lblFindError.Text =
                    "⚠️ ID number is required.";
                return;
            }

            if (!System.Text.RegularExpressions.Regex.IsMatch(
                idnum, @"^\d{13}$"))
            {
                lblFindError.Text =
                    "⚠️ ID number must be exactly 13 digits.";
                return;
            }

            DataTable dt = DBHelper.GetData(
                @"SELECT UserID, FullName
          FROM   Users
          WHERE  Username = @U
          AND    IDNumber = @I
          AND    IsActive = 1",
                new SqlParameter[]
                {
            new SqlParameter("@U", username),
            new SqlParameter("@I", idnum)
                });

            if (dt.Rows.Count == 0)
            {
                lblFindError.Text =
                    "⚠️ No account found with those details. " +
                    "Please check and try again.";
                return;
            }

            Session["FPUserID"] =
                dt.Rows[0]["UserID"].ToString();
            lblName.Text =
                dt.Rows[0]["FullName"].ToString();

            pnlFind.Visible = false;
            pnlReset.Visible = true;
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            lblResetError.Text = "";

            if (Session["FPUserID"] == null)
            {
                lblResetError.Text =
                    "⚠️ Session expired. Please start again.";
                pnlReset.Visible = false;
                pnlFind.Visible = true;
                return;
            }

            string newpwd = txtNewPwd.Text.Trim();
            string confpwd = txtConfPwd.Text.Trim();

            if (newpwd == "")
            {
                lblResetError.Text =
                    "⚠️ New password is required.";
                return;
            }

            if (newpwd.Length < 6)
            {
                lblResetError.Text =
                    "⚠️ Password must be at least 6 characters.";
                return;
            }

            bool hasUpper = System.Text.RegularExpressions
                .Regex.IsMatch(newpwd, @"[A-Z]");
            bool hasLower = System.Text.RegularExpressions
                .Regex.IsMatch(newpwd, @"[a-z]");
            bool hasDigit = System.Text.RegularExpressions
                .Regex.IsMatch(newpwd, @"[0-9]");
            bool hasSpec = System.Text.RegularExpressions
                .Regex.IsMatch(newpwd,
                    @"[!@#$%^&*()\-_=+\[\]{}|;:',.<>?/`~\\]");

            if (!hasUpper || !hasLower || !hasDigit || !hasSpec)
            {
                lblResetError.Text =
                    "⚠️ Password must include at least: " +
                    "one uppercase letter (A-Z), " +
                    "one lowercase letter (a-z), " +
                    "one number (0-9), and one special character " +
                    "(e.g. @#$%!).";
                return;
            }

            if (confpwd == "")
            {
                lblResetError.Text =
                    "⚠️ Please confirm your new password.";
                return;
            }

            if (newpwd != confpwd)
            {
                lblResetError.Text =
                    "⚠️ Passwords do not match.";
                return;
            }

            try
            {
                DBHelper.Execute(
                    @"UPDATE Users
              SET    PasswordHash = @P
              WHERE  UserID       = @ID",
                    new SqlParameter[]
                    {
                new SqlParameter("@P",  newpwd),
                new SqlParameter("@ID",
                    Session["FPUserID"].ToString())
                    });

                Session.Remove("FPUserID");

                lblDoneMsg.Text =
                    "Your password has been changed. " +
                    "You can now log in with your new password.";

                pnlReset.Visible = false;
                pnlDone.Visible = true;
            }
            catch (Exception ex)
            {
                lblResetError.Text =
                    "⚠️ Error saving password: " + ex.Message;
            }
        }
    }
}