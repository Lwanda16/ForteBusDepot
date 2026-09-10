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
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string fullName = txtFullName.Text.Trim();
            string idNum = txtIDNumber.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string email = txtEmail.Text.Trim();
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirm = txtConfirmPass.Text.Trim();
            string role = ddlRole.SelectedValue;

            // ── SERVER-SIDE VALIDATION ────────────────────────────

            // Terms
            if (!chkTerms.Checked)
            {
                lblRegErr.Text =
                    "⚠️ You must agree to the Terms " +
                    "and Conditions.";
                return;
            }

            // Required fields
            if (fullName == "" || idNum == "" ||
                phone == "" || email == "" ||
                username == "" || password == "" ||
                confirm == "")
            {
                lblRegErr.Text =
                    "⚠️ All fields are required.";
                return;
            }

            // Full name — must have at least 2 words
            if (!System.Text.RegularExpressions.Regex.IsMatch(
                fullName, @"^[a-zA-Z]+(\s[a-zA-Z]+)+$"))
            {
                lblRegErr.Text =
                    "⚠️ Please enter your full name " +
                    "(first and last name, letters only).";
                return;
            }

            // ID number — exactly 13 digits
            if (!System.Text.RegularExpressions.Regex.IsMatch(
                idNum, @"^\d{13}$"))
            {
                lblRegErr.Text =
                    "⚠️ ID number must be exactly 13 digits.";
                return;
            }

            // Phone — 10 digits
            string phoneClean = phone.Replace(" ", "").Replace("-", "");
            if (!System.Text.RegularExpressions.Regex.IsMatch(
                phoneClean, @"^\d{10}$"))
            {
                lblRegErr.Text =
                    "⚠️ Phone number must be 10 digits.";
                return;
            }

            // Email format
            if (!System.Text.RegularExpressions.Regex.IsMatch(
                email,
                @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                lblRegErr.Text =
                    "⚠️ Please enter a valid email address.";
                return;
            }

            // Username — 4 to 20 chars, letters/numbers/underscore
            if (!System.Text.RegularExpressions.Regex.IsMatch(
                username, @"^[a-zA-Z0-9_]{4,20}$"))
            {
                lblRegErr.Text =
                    "⚠️ Username must be 4–20 characters. " +
                    "Letters, numbers and underscores only.";
                return;
            }

            // Password strength
            bool hasUpper = System.Text.RegularExpressions
                .Regex.IsMatch(password, @"[A-Z]");
            bool hasLower = System.Text.RegularExpressions
                .Regex.IsMatch(password, @"[a-z]");
            bool hasDigit = System.Text.RegularExpressions
                .Regex.IsMatch(password, @"[0-9]");
            bool hasSpec = System.Text.RegularExpressions
                .Regex.IsMatch(password,
                    @"[!@#$%^&*()\-_=+\[\]{}|;:',.<>?/`~\\]");

            if (password.Length < 6 || !hasUpper ||
                !hasLower || !hasDigit || !hasSpec)
            {
                lblRegErr.Text =
                    "⚠️ Password must be at least 6 characters " +
                    "and include an uppercase letter, " +
                    "a lowercase letter, a number, " +
                    "and a special character (e.g. @#$%!).";
                return;
            }

            // Passwords match
            if (password != confirm)
            {
                lblRegErr.Text =
                    "⚠️ Passwords do not match.";
                return;
            }

            // Username already taken
            DataTable existing = DBHelper.GetData(
                @"SELECT COUNT(*) AS Total FROM Users
          WHERE Username = @Username",
                new SqlParameter[]
                {
            new SqlParameter("@Username", username)
                });

            if (existing.Rows.Count > 0 &&
                int.Parse(existing.Rows[0]["Total"]
                    .ToString()) > 0)
            {
                lblRegErr.Text =
                    "⚠️ That username is already taken. " +
                    "Please choose another.";
                return;
            }

            // ── SAVE TO DATABASE ──────────────────────────────────
            try
            {
                SqlParameter[] p =
                {
            new SqlParameter("@FullName", fullName),
            new SqlParameter("@Username", username),
            new SqlParameter("@Password", password),
            new SqlParameter("@Role",     role),
            new SqlParameter("@Phone",    phone),
            new SqlParameter("@Email",    email),
            new SqlParameter("@IDNumber", idNum),
        };

                DBHelper.Execute(
                    @"INSERT INTO Users
              (FullName, Username, PasswordHash,
               Role, Phone, Email, IDNumber)
              VALUES
              (@FullName, @Username, @Password,
               @Role, @Phone, @Email, @IDNumber)",
                    p);

                Session["Username"] = fullName;
                Session["Role"] = role;
                Session["IsAdmin"] = false;

                if (role == "driver")
                    Response.Redirect("~/DriverPortal.aspx");
                else
                    Response.Redirect("~/PassengerPortal.aspx");
            }
            catch (Exception ex)
            {
                lblRegErr.Text = "⚠️ Error: " + ex.Message;
            }
        }
    }
}