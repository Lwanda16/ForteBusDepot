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
    public partial class DeleteAccount
        : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            // Admin cannot delete their own account
            if (Session["Role"].ToString() == "admin")
            {
                Response.Redirect("~/Dashboard.aspx");
                return;
            }
        }

        protected void btnDelete_Click(
            object sender, EventArgs e)
        {
            lblDelErr.Text = "";

            string name = Session["Username"].ToString();
            string pwd = txtDelPwd.Text.Trim();
            string conf = txtDelConfirm.Text.Trim();

            if (pwd == "")
            {
                lblDelErr.Text =
                    "⚠️ Please enter your password.";
                return;
            }

            if (conf.ToUpper() != "DELETE")
            {
                lblDelErr.Text =
                    "⚠️ Please type DELETE to confirm.";
                return;
            }

            // Verify password
            DataTable dt = DBHelper.GetData(
                @"SELECT COUNT(*) AS Total FROM Users
                  WHERE FullName     = @Name
                  AND   PasswordHash = @Pwd",
                new SqlParameter[]
                {
                    new SqlParameter("@Name", name),
                    new SqlParameter("@Pwd",  pwd),
                });

            if (int.Parse(dt.Rows[0]["Total"]
                .ToString()) == 0)
            {
                lblDelErr.Text =
                    "⚠️ Incorrect password.";
                return;
            }

            // Delete account
            DBHelper.Execute(
                @"DELETE FROM Users
                  WHERE FullName = @Name",
                new SqlParameter[]
                {
                    new SqlParameter("@Name", name)
                });

            // Clear session
            Session.Clear();
            Session.Abandon();

            pnlConfirm.Visible = false;
            pnlDelDone.Visible = true;
        }
    }
}