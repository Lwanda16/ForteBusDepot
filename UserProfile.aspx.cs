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
    public partial class UserProfile
        : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
                LoadProfile();
        }

        private void LoadProfile()
        {
            string name = Session["Username"].ToString();

            DataTable dt = DBHelper.GetData(
                @"SELECT FullName, Username, Role,
                         Phone, Email, RegisteredOn,
                         IsActive
                  FROM   Users
                  WHERE  FullName = @Name",
                new SqlParameter[]
                {
                    new SqlParameter("@Name", name)
                });

            if (dt.Rows.Count == 0) return;

            DataRow r = dt.Rows[0];

            string fullName = r["FullName"].ToString();
            string initial = fullName.Length > 0
                ? fullName[0].ToString().ToUpper() : "U";

            lblBigInitial.Text = initial;
            lblPFullName.Text = fullName;
            lblPUsername.Text = r["Username"].ToString();
            lblPPhone.Text = r["Phone"].ToString();
            lblPEmail.Text = r["Email"].ToString();
            lblPDate.Text = Convert.ToDateTime(
                r["RegisteredOn"])
                .ToString("dd MMM yyyy");
            lblPStatus.Text =
                r["IsActive"].ToString() == "True"
                ? "Active" : "Suspended";

            string role = r["Role"].ToString();
            lblPRole.Text =
                role == "admin" ? "System Administrator"
                : role == "driver" ? "Bus Driver"
                : "Passenger";

            // Pre-fill update fields
            txtUpdPhone.Text = r["Phone"].ToString();
            txtUpdEmail.Text = r["Email"].ToString();
        }

        protected void btnUpdate_Click(
            object sender, EventArgs e)
        {
            lblUpdateMsg.Text = "";
            string name = Session["Username"].ToString();

            // Validate phone
            string phone = txtUpdPhone.Text.Trim()
                .Replace(" ", "").Replace("-", "");
            if (phone != "" &&
                !System.Text.RegularExpressions.Regex
                    .IsMatch(phone, @"^\d{10}$"))
            {
                lblUpdateMsg.Text =
                    "⚠️ Phone must be 10 digits.";
                return;
            }

            // Validate email
            string email = txtUpdEmail.Text.Trim();
            if (email != "" &&
                !System.Text.RegularExpressions.Regex
                    .IsMatch(email,
                        @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                lblUpdateMsg.Text =
                    "⚠️ Please enter a valid email address.";
                return;
            }

            // Update phone and email
            if (phone != "" || email != "")
            {
                DBHelper.Execute(
                    @"UPDATE Users
                      SET Phone = @Phone, Email = @Email
                      WHERE FullName = @Name",
                    new SqlParameter[]
                    {
                        new SqlParameter("@Phone", phone),
                        new SqlParameter("@Email", email),
                        new SqlParameter("@Name",  name),
                    });
            }

            // Change password if fields filled
            string curr = txtCurrPwd.Text.Trim();
            string newp = txtNewPwd.Text.Trim();
            string conf = txtConfPwd.Text.Trim();

            if (curr != "" || newp != "" || conf != "")
            {
                if (curr == "" || newp == "" || conf == "")
                {
                    lblUpdateMsg.Text =
                        "⚠️ Fill in all three password " +
                        "fields to change your password.";
                    return;
                }

                // Verify current password
                DataTable check = DBHelper.GetData(
                    @"SELECT COUNT(*) AS Total FROM Users
                      WHERE FullName     = @Name
                      AND   PasswordHash COLLATE Latin1_General_CS_AS
                                         = @Pwd",
                    new SqlParameter[]
                    {
                        new SqlParameter("@Name", name),
                        new SqlParameter("@Pwd",  curr),
                    });

                if (int.Parse(check.Rows[0]["Total"]
                    .ToString()) == 0)
                {
                    lblUpdateMsg.Text =
                        "⚠️ Current password is incorrect.";
                    return;
                }

                // Validate new password strength
                bool hasUpper = System.Text
                    .RegularExpressions.Regex
                    .IsMatch(newp, @"[A-Z]");
                bool hasLower = System.Text
                    .RegularExpressions.Regex
                    .IsMatch(newp, @"[a-z]");
                bool hasDigit = System.Text
                    .RegularExpressions.Regex
                    .IsMatch(newp, @"[0-9]");
                bool hasSpec = System.Text
                    .RegularExpressions.Regex
                    .IsMatch(newp,
                        @"[!@#$%^&*()\-_=+\[\]{}|;:',.<>?/`~\\]");

                if (newp.Length < 6 || !hasUpper ||
                    !hasLower || !hasDigit || !hasSpec)
                {
                    lblUpdateMsg.Text =
                        "⚠️ New password must be at least " +
                        "6 characters with uppercase, " +
                        "lowercase, number and special char.";
                    return;
                }

                if (newp != conf)
                {
                    lblUpdateMsg.Text =
                        "⚠️ New passwords do not match.";
                    return;
                }

                DBHelper.Execute(
                    @"UPDATE Users
                      SET PasswordHash = @Pwd
                      WHERE FullName   = @Name",
                    new SqlParameter[]
                    {
                        new SqlParameter("@Pwd",  newp),
                        new SqlParameter("@Name", name),
                    });
            }

            lblUpdateMsg.Text =
                "✅ Profile updated successfully.";
            LoadProfile();
        }
    }
}