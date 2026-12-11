using System;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;
using System.Text.RegularExpressions;

namespace TechGurusGroup13
{
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            lblRegErr.Text = "";

            string fullName = txtFullName.Text.Trim();
            string idType = ddlIDType.SelectedValue;
            string idNum = txtIDNumber.Text.Trim().ToUpper();
            string phone = txtPhone.Text.Trim();
            string email = txtEmail.Text.Trim();
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirm = txtConfirmPass.Text.Trim();
            string role = ddlRole.SelectedValue;

            // ─────────────────────────────────────────────
            // 1. TERMS
            // ─────────────────────────────────────────────
            if (!chkTerms.Checked)
            {
                lblRegErr.Text = "⚠️ You must agree to the Terms and Conditions.";
                return;
            }

            // ─────────────────────────────────────────────
            // 2. REQUIRED FIELDS
            // ─────────────────────────────────────────────
            if (fullName == "" ||
                idNum == "" ||
                phone == "" ||
                email == "" ||
                username == "" ||
                password == "" ||
                confirm == "")
            {
                lblRegErr.Text = "⚠️ All fields are required.";
                return;
            }

            // ─────────────────────────────────────────────
            // 3. FULL NAME
            // ─────────────────────────────────────────────
            if (!Regex.IsMatch(fullName, @"^[a-zA-Z]+(\s[a-zA-Z]+)+$"))
            {
                lblRegErr.Text = "⚠️ Please enter your full name (first and last name, letters only).";
                return;
            }

            // ─────────────────────────────────────────────
            // 4. IDENTIFICATION (WITH CALENDAR DATE VALIDATION)
            // ─────────────────────────────────────────────
            if (idType == "SAID")
            {
                string idError;
                if (!ValidateSouthAfricanID(idNum, out idError))
                {
                    lblRegErr.Text = "⚠️ " + idError;
                    return;
                }
            }
            else if (idType == "Passport")
            {
                if (!Regex.IsMatch(idNum, @"^[A-Z0-9]{6,20}$"))
                {
                    lblRegErr.Text = "⚠️ Passport number must contain 6–20 letters or numbers.";
                    return;
                }
            }
            else
            {
                lblRegErr.Text = "⚠️ Please select an identification type.";
                return;
            }

            // ─────────────────────────────────────────────
            // 5. PHONE
            // ─────────────────────────────────────────────
            string phoneClean = phone.Replace(" ", "").Replace("-", "");

            bool validSAPhone = Regex.IsMatch(phoneClean, @"^0[678]\d{8}$");
            bool validInternationalPhone = Regex.IsMatch(phoneClean, @"^\+[1-9]\d{7,14}$");

            if (!validSAPhone && !validInternationalPhone)
            {
                lblRegErr.Text = "⚠️ Enter a valid South African mobile number or international number starting with +.";
                return;
            }

            // ─────────────────────────────────────────────
            // 6. EMAIL
            // ─────────────────────────────────────────────
            if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                lblRegErr.Text = "⚠️ Please enter a valid email address.";
                return;
            }

            // ─────────────────────────────────────────────
            // 7. USERNAME
            // ─────────────────────────────────────────────
            if (!Regex.IsMatch(username, @"^[a-zA-Z0-9_]{4,20}$"))
            {
                lblRegErr.Text = "⚠️ Username must be 4–20 characters. Letters, numbers and underscores only.";
                return;
            }

            // ─────────────────────────────────────────────
            // 8. PASSWORD
            // ─────────────────────────────────────────────
            bool hasUpper = Regex.IsMatch(password, @"[A-Z]");
            bool hasLower = Regex.IsMatch(password, @"[a-z]");
            bool hasDigit = Regex.IsMatch(password, @"[0-9]");
            bool hasSpecial = Regex.IsMatch(password, @"[!@#$%^&*()\-_=+\[\]{}|;:',.<>?/`~\\]");

            if (password.Length < 6 || !hasUpper || !hasLower || !hasDigit || !hasSpecial)
            {
                lblRegErr.Text = "⚠️ Password must be at least 6 characters and include an uppercase letter, a lowercase letter, a number and a special character.";
                return;
            }

            // ─────────────────────────────────────────────
            // 9. CONFIRM PASSWORD
            // ─────────────────────────────────────────────
            if (password != confirm)
            {
                lblRegErr.Text = "⚠️ Passwords do not match.";
                return;
            }

            // ─────────────────────────────────────────────
            // 10. ONLY PASSENGERS SELF-REGISTER
            // ─────────────────────────────────────────────
            if (role != "passenger")
            {
                lblRegErr.Text = "⚠️ Only passengers can register here.";
                return;
            }

            try
            {
                // 11. DUPLICATE IDENTIFICATION
                DataTable existingID = DBHelper.GetData(
                    @"SELECT COUNT(*) AS Total FROM Users WHERE IDNumber = @IDNumber",
                    new SqlParameter[] { new SqlParameter("@IDNumber", idNum) });

                if (existingID.Rows.Count > 0 && Convert.ToInt32(existingID.Rows[0]["Total"]) > 0)
                {
                    lblRegErr.Text = "⚠️ This ID or passport number is already registered.";
                    return;
                }

                // 12. DUPLICATE EMAIL
                DataTable existingEmail = DBHelper.GetData(
                    @"SELECT COUNT(*) AS Total FROM Users WHERE Email = @Email",
                    new SqlParameter[] { new SqlParameter("@Email", email) });

                if (existingEmail.Rows.Count > 0 && Convert.ToInt32(existingEmail.Rows[0]["Total"]) > 0)
                {
                    lblRegErr.Text = "⚠️ This email address is already registered.";
                    return;
                }

                // 13. DUPLICATE USERNAME
                DataTable existingUsername = DBHelper.GetData(
                    @"SELECT COUNT(*) AS Total FROM Users WHERE Username = @Username",
                    new SqlParameter[] { new SqlParameter("@Username", username) });

                if (existingUsername.Rows.Count > 0 && Convert.ToInt32(existingUsername.Rows[0]["Total"]) > 0)
                {
                    lblRegErr.Text = "⚠️ That username is already taken. Please choose another.";
                    return;
                }

                // 14. SAVE USER
                SqlParameter[] parameters =
                {
    new SqlParameter("@FullName", fullName),
    new SqlParameter("@Username", username),
    new SqlParameter("@Password", password),
    new SqlParameter("@Role", role),
    new SqlParameter("@Phone", phoneClean),
    new SqlParameter("@Email", email),
    new SqlParameter("@IDNumber", idNum),
    new SqlParameter("@IDType", idType)
};

                DBHelper.Execute(
                    @"INSERT INTO Users
      (FullName, Username, PasswordHash, Role, Phone, Email, IDNumber, IdentificationType)
      VALUES
      (@FullName, @Username, @Password, @Role, @Phone, @Email, @IDNumber, @IDType)",
                    parameters);

                // 15. CREATE SESSION
                Session["Username"] = fullName;
                Session["LoginName"] = username;
                Session["Role"] = "passenger";
                Session["IsAdmin"] = false;

                Response.Redirect("~/PassengerPortal.aspx");
            }
            catch (Exception ex)
            {
                lblRegErr.Text = "⚠️ Error: " + ex.Message;
            }
        }

        // ─────────────────────────────────────────────────
        // SOUTH AFRICAN ID VALIDATION (CALENDAR DATE & CHECKSUM)
        // ─────────────────────────────────────────────────
        private bool ValidateSouthAfricanID(string idNumber, out string errorMessage)
        {
            errorMessage = "";

            // 1. Basic length and numeric requirements
            if (string.IsNullOrWhiteSpace(idNumber) || idNumber.Length != 13 || !idNumber.All(char.IsDigit))
            {
                errorMessage = "South African ID number must be exactly 13 digits.";
                return false;
            }

            // 2. Extract Year, Month, Day from YYMMDD
            int year = int.Parse(idNumber.Substring(0, 2));
            int month = int.Parse(idNumber.Substring(2, 2));
            int day = int.Parse(idNumber.Substring(4, 2));

            int currentTwoDigitYear = DateTime.Now.Year % 100;
            int fullYear = (year <= currentTwoDigitYear) ? (2000 + year) : (1900 + year);

            // 3. Strict Calendar Date Check
            try
            {
                DateTime dob = new DateTime(fullYear, month, day);
            }
            catch (ArgumentOutOfRangeException)
            {
                errorMessage = "Invalid calendar date in ID number (YYMMDD is not a valid date).";
                return false;
            }

            // 4. Citizenship digit check (0 = SA Citizen, 1 = Permanent Resident)
            int citizenship = int.Parse(idNumber.Substring(10, 1));
            if (citizenship != 0 && citizenship != 1)
            {
                errorMessage = "Invalid citizenship status digit in ID number.";
                return false;
            }

            // 5. Checksum Check
            if (!IsValidSAIDChecksum(idNumber))
            {
                errorMessage = "Please enter a valid South African ID number (invalid checksum).";
                return false;
            }

            return true;
        }

        private bool IsValidSAIDChecksum(string idNumber)
        {
            int sum = 0;

            for (int i = 0; i < 12; i += 2)
            {
                sum += int.Parse(idNumber[i].ToString());
            }

            string evenDigits = "";
            for (int i = 1; i < 12; i += 2)
            {
                evenDigits += idNumber[i];
            }

            int doubled = int.Parse(evenDigits) * 2;

            foreach (char digit in doubled.ToString())
            {
                sum += int.Parse(digit.ToString());
            }

            int checkDigit = (10 - (sum % 10)) % 10;

            return checkDigit == int.Parse(idNumber[12].ToString());
        }
    }
}