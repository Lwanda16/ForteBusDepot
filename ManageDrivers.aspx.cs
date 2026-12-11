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
    public partial class ManageDrivers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null ||
                Session["Role"].ToString() != "admin")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadDriverTable();
                LoadDropdowns();
                LoadLeaveTable();
            }
        }

        private void LoadDriverTable()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT DriverID, FullName, LicenceCode,
                         LicenceExpiry, Phone, 
                         HireDate, Status
                  FROM Driver
                  ORDER BY DriverID");

            gvDrivers.DataSource = dt;
            gvDrivers.DataBind();
        }

        private void LoadDropdowns()
        {
            // 1. Populate Driver dropdown for SHIFT ASSIGNMENT (Excludes drivers on leave)
            DataTable dtD = DBHelper.GetData(
                @"SELECT d.DriverID + ' – ' + d.FullName AS Label,
                         d.DriverID AS Value
                  FROM Driver d
                  WHERE d.Status NOT IN ('On Leave', 'Suspended')
                  AND NOT EXISTS (
                      SELECT 1 FROM DriverLeave l
                      WHERE l.DriverID = d.DriverID
                      AND   l.Status   = 'Approved'
                      AND   GETDATE() BETWEEN l.LeaveStart AND l.LeaveEnd)
                  ORDER BY d.DriverID");

            ddlDriver.DataSource = dtD;
            ddlDriver.DataTextField = "Label";
            ddlDriver.DataValueField = "Value";
            ddlDriver.DataBind();
            ddlDriver.Items.Insert(0, "-- Select Driver --");

            // 2. Populate Driver dropdown for LEAVE MANAGEMENT (All drivers)
            DataTable dtLeaveDrivers = DBHelper.GetData(
                @"SELECT DriverID + ' – ' + FullName AS Label,
                         DriverID AS Value
                  FROM Driver 
                  ORDER BY DriverID");

            ddlLeaveDriver.DataSource = dtLeaveDrivers;
            ddlLeaveDriver.DataTextField = "Label";
            ddlLeaveDriver.DataValueField = "Value";
            ddlLeaveDriver.DataBind();
            ddlLeaveDriver.Items.Insert(0, "-- Select Driver --");

            // 3. Load active routes along with their assigned Bus
            DataTable dtR = DBHelper.GetData(
                @"SELECT RouteID, 
                         RouteID + ' (Bus: ' + ISNULL(BusID, 'Unassigned') + ')' AS DisplayLabel 
                  FROM Route 
                  WHERE Status='Active' 
                  ORDER BY RouteID");

            ddlDriverRoute.DataSource = dtR;
            ddlDriverRoute.DataTextField = "DisplayLabel";
            ddlDriverRoute.DataValueField = "RouteID";
            ddlDriverRoute.DataBind();
            ddlDriverRoute.Items.Insert(0, "-- Select Route --");
        }

        protected void btnRegDriver_Click( object sender, EventArgs e)
        {
            // ── VALIDATION ────────────────────────────────────
            if (txtDriverID.Text.Trim() == "" ||
                ddlDriverIDType.SelectedValue == "" ||
                txtDriverIDNumber.Text.Trim() == "" ||
                txtDriverName.Text.Trim() == "" ||
                txtPhone.Text.Trim() == "" ||
                txtHireDate.Text.Trim() == "" ||
                txtExpiry.Text.Trim() == "" ||
                txtDriverEmail.Text.Trim() == "" ||
                txtDriverUsername.Text.Trim() == "")
            {
                lblRegMsg.Text =
                    "⚠️ All fields are required.";
                return;
            }

            // Driver ID format
            if (!System.Text.RegularExpressions.Regex
                .IsMatch(txtDriverID.Text.Trim().ToUpper(),
                    @"^D\d{3}$"))
            {
                lblRegMsg.Text =
                    "⚠️ Driver ID must follow the " +
                    "format DXXX (e.g. D032).";
                return;
            }

            // ── PERSONAL IDENTIFICATION ─────────────────────
            string idType = ddlDriverIDType.SelectedValue;
            string idNumber = txtDriverIDNumber.Text.Trim();

            if (idType == "SAID")
            {
                if (!System.Text.RegularExpressions.Regex
                    .IsMatch(idNumber, @"^\d{13}$"))
                {
                    lblRegMsg.Text =
                        "⚠️ South African ID must contain exactly 13 digits.";
                    return;
                }
            }
            else if (idType == "Passport")
            {
                if (!System.Text.RegularExpressions.Regex
                    .IsMatch(idNumber, @"^[A-Za-z0-9]{6,20}$"))
                {
                    lblRegMsg.Text =
                        "⚠️ Passport number must contain 6–20 letters or numbers.";
                    return;
                }
            }

            // Full name — at least 2 words
            if (!System.Text.RegularExpressions.Regex
                .IsMatch(txtDriverName.Text.Trim(),
                    @"^[a-zA-Z]+(\s[a-zA-Z.]+)+$"))
            {
                lblRegMsg.Text =
                    "⚠️ Please enter a full name " +
                    "(first and last name).";
                return;
            }

            // ── PHONE NUMBER ────────────────────────────────
            string dPhone = txtPhone.Text.Trim()
                .Replace(" ", "")
                .Replace("-", "");

            bool validSAPhone =
                System.Text.RegularExpressions.Regex
                    .IsMatch(dPhone, @"^0[678]\d{8}$");

            bool validInternationalPhone =
                System.Text.RegularExpressions.Regex
                    .IsMatch(dPhone, @"^\+[1-9]\d{7,14}$");

            if (!validSAPhone && !validInternationalPhone)
            {
                lblRegMsg.Text =
                    "⚠️ Enter a valid phone number, e.g. " +
                    "0712345678 or +27821234567.";
                return;
            }

            // Email format
            if (!System.Text.RegularExpressions.Regex
                .IsMatch(txtDriverEmail.Text.Trim(),
                    @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                lblRegMsg.Text =
                    "⚠️ Please enter a valid email address.";
                return;
            }

            // Username — 4 to 20 chars, no spaces
            if (!System.Text.RegularExpressions.Regex
                .IsMatch(txtDriverUsername.Text.Trim(),
                    @"^[a-zA-Z0-9_.]{4,20}$"))
            {
                lblRegMsg.Text =
                    "⚠️ Username must be 4–20 characters. " +
                    "Letters, numbers, dots and underscores " +
                    "only. No spaces.";
                return;
            }

            // Hire date — valid and not in future
            DateTime hireDate;
            if (!DateTime.TryParse(
                txtHireDate.Text.Trim(), out hireDate))
            {
                lblRegMsg.Text =
                    "⚠️ Hire date must be a valid date " +
                    "(e.g. 2024-01-15).";
                return;
            }
            if (hireDate > DateTime.Today)
            {
                lblRegMsg.Text =
                    "⚠️ Hire date cannot be in the future.";
                return;
            }

            // Licence expiry — must be future date
            DateTime expiry;
            if (!DateTime.TryParse(
                txtExpiry.Text.Trim(), out expiry))
            {
                lblRegMsg.Text =
                    "⚠️ Licence expiry must be a valid date.";
                return;
            }
            if (expiry <= DateTime.Today)
            {
                lblRegMsg.Text =
                    "⚠️ Licence expiry must be in the future.";
                return;
            }

            string driverID =
                txtDriverID.Text.Trim().ToUpper();
            string username =
                txtDriverUsername.Text.Trim().ToLower();
            string email =
                txtDriverEmail.Text.Trim();
            string defaultPassword = "Forte@2026";

            try
            {
                // Check Driver ID not already taken
                DataTable existID = DBHelper.GetData(
                    @"SELECT COUNT(*) AS Total
                      FROM Driver
                      WHERE DriverID = @ID",
                    new SqlParameter[]
                    {
                new SqlParameter("@ID", driverID)
                    });

                if (int.Parse(existID.Rows[0]["Total"]
                    .ToString()) > 0)
                {
                    lblRegMsg.Text =
                        "⚠️ Driver ID " + driverID +
                        " already exists.";
                    return;
                }

                // Check personal ID / passport not already registered
                DataTable existPersonalID = DBHelper.GetData(
                    @"SELECT COUNT(*) AS Total
                      FROM Users
                      WHERE IDNumber = @IDNumber",
                    new SqlParameter[]
                    {
                new SqlParameter("@IDNumber", idNumber)
                    });

                if (int.Parse(
                    existPersonalID.Rows[0]["Total"].ToString()) > 0)
                {
                    lblRegMsg.Text =
                        "⚠️ This ID / passport number is already registered.";
                    return;
                }

                // Check username not already taken
                DataTable existUser = DBHelper.GetData(
                    @"SELECT COUNT(*) AS Total
                      FROM Users
                      WHERE Username = @Username",
                    new SqlParameter[]
                    {
                new SqlParameter("@Username",
                    username)
                    });

                if (int.Parse(existUser.Rows[0]["Total"]
                    .ToString()) > 0)
                {
                    lblRegMsg.Text =
                        "⚠️ Username '" + username +
                        "' is already taken. " +
                        "Please choose a different username.";
                    return;
                }

                // ── INSERT INTO DRIVER TABLE ───────────────────
                DBHelper.Execute(
                    @"INSERT INTO Driver
                      (DriverID, FullName, LicenceCode,
                       LicenceExpiry, Phone,
                       HireDate, Status)
                      VALUES
                      (@DriverID, @FullName, @Licence,
                       @Expiry, @Phone,
                       @HireDate, 'Off Duty')",
                    new SqlParameter[]
                    {
                new SqlParameter("@DriverID",
                    driverID),
                new SqlParameter("@FullName",
                    txtDriverName.Text.Trim()),
                new SqlParameter("@Licence",
                    ddlLicence.SelectedValue),
                new SqlParameter("@Expiry",
                    expiry),
                new SqlParameter("@Phone", 
                    dPhone),
                new SqlParameter("@HireDate",
                    hireDate),
                    });

                // ── CREATE LOGIN ACCOUNT IN USERS TABLE ────────
                DBHelper.Execute(
                    @"INSERT INTO Users
                      (FullName, Username, PasswordHash,
                       Role, Phone, Email,
                       IDNumber, IdentificationType)
                      VALUES
                    (@FullName, @Username, @Password,
                     'driver', @Phone, @Email,
                     @IDNumber, @IDType)",
                new SqlParameter[]
                {
                new SqlParameter("@FullName",
                    txtDriverName.Text.Trim()),

                new SqlParameter("@Username",
                    username),

                new SqlParameter("@Password",
                    defaultPassword),

                new SqlParameter("@Phone",
                    dPhone),

                new SqlParameter("@Email",
                    email),

                new SqlParameter("@IDNumber",
                    idNumber),

                new SqlParameter("@IDType",
                    idType),
                });

                // ── SUCCESS MESSAGE ────────────────────────────
                lblRegMsg.Text =
                    "✅ Driver " +
                    txtDriverName.Text.Trim() +
                    " registered successfully." +
                    "<br/>🔑 Login username: <strong>" +
                    username + "</strong>" +
                    "<br/>🔒 Default password: <strong>" +
                    defaultPassword + "</strong>" +
                    "<br/>⚠️ Please give these credentials " +
                    "to the driver. They should change " +
                    "their password on first login.";

                // Clear form
                txtDriverID.Text = "";
                ddlDriverIDType.SelectedIndex = 0;
                txtDriverIDNumber.Text = "";
                txtDriverName.Text = "";
                txtPhone.Text = "";
                txtHireDate.Text = "";
                txtExpiry.Text = "";
                txtDriverEmail.Text = "";
                txtDriverUsername.Text = "";

                LoadDriverTable();
                LoadDropdowns();
            }
            catch (Exception ex)
            {
                if (ex.Message.Contains("PRIMARY KEY"))
                    lblRegMsg.Text =
                        "⚠️ Driver ID already exists.";
                else
                    lblRegMsg.Text =
                        "⚠️ Error: " + ex.Message;
            }
        }

        private void LoadLeaveTable()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT l.LeaveID, l.DriverID,
                 d.FullName, l.LeaveType,
                 l.LeaveStart, l.LeaveEnd,
                 l.Status,
                 ISNULL(l.Reason,'—') AS Reason
          FROM DriverLeave l
          JOIN Driver d
            ON l.DriverID = d.DriverID
          ORDER BY l.LeaveStart DESC");

            gvLeave.DataSource = dt;
            gvLeave.DataBind();
        }

        protected void btnGrantLeave_Click(
            object sender, EventArgs e)
        {
            lblLeaveMsg.Text = "";

            if (ddlLeaveDriver.SelectedValue ==
                    "-- Select Driver --")
            {
                lblLeaveMsg.Text =
                    "⚠️ Please select a driver.";
                return;
            }

            DateTime leaveStart, leaveEnd;

            if (!DateTime.TryParse(
                txtLeaveStart.Text.Trim(), out leaveStart))
            {
                lblLeaveMsg.Text =
                    "⚠️ Please enter a valid start date.";
                return;
            }

            if (!DateTime.TryParse(
                txtLeaveEnd.Text.Trim(), out leaveEnd))
            {
                lblLeaveMsg.Text =
                    "⚠️ Please enter a valid end date.";
                return;
            }

            if (leaveEnd < leaveStart)
            {
                lblLeaveMsg.Text =
                    "⚠️ End date must be after start date.";
                return;
            }

            string driverID =
                ddlLeaveDriver.SelectedValue;

            try
            {
                // Save leave record
                DBHelper.Execute(
                    @"INSERT INTO DriverLeave
              (DriverID, LeaveStart, LeaveEnd,
               LeaveType, Reason, ApprovedBy)
              VALUES
              (@DriverID, @Start, @End,
               @Type, @Reason, @By)",
                    new SqlParameter[]
                    {
                new SqlParameter("@DriverID",
                    driverID),
                new SqlParameter("@Start",
                    leaveStart),
                new SqlParameter("@End",
                    leaveEnd),
                new SqlParameter("@Type",
                    ddlLeaveType.SelectedValue),
                new SqlParameter("@Reason",
                    txtLeaveReason.Text.Trim() == ""
                    ? (object)DBNull.Value
                    : txtLeaveReason.Text.Trim()),
                new SqlParameter("@By",
                    Session["Username"].ToString()),
                    });

                // Update driver status to On Leave
                DBHelper.Execute(
                    @"UPDATE Driver
              SET Status = 'On Leave'
              WHERE DriverID = @DriverID",
                    new SqlParameter[]
                    {
                new SqlParameter("@DriverID",
                    driverID)
                    });

                // Remove from any shifts during leave
                DBHelper.Execute(
                    @"DELETE FROM Shift
              WHERE DriverID = @DriverID
              AND ShiftDate BETWEEN
                  @Start AND @End",
                    new SqlParameter[]
                    {
                new SqlParameter("@DriverID",
                    driverID),
                new SqlParameter("@Start",
                    leaveStart),
                new SqlParameter("@End",
                    leaveEnd),
                    });

                lblLeaveMsg.Text =
                    "✅ Leave granted for " +
                    ddlLeaveDriver
                        .SelectedItem.Text +
                    " from " +
                    leaveStart.ToString("dd MMM yyyy") +
                    " to " +
                    leaveEnd.ToString("dd MMM yyyy") +
                    ". Driver removed from shifts " +
                    "during this period.";

                txtLeaveStart.Text = "";
                txtLeaveEnd.Text = "";
                txtLeaveReason.Text = "";

                LoadLeaveTable();
                LoadDriverTable();
                LoadDropdowns();
            }
            catch (Exception ex)
            {
                lblLeaveMsg.Text =
                    "⚠️ Error: " + ex.Message;
            }
        }

        protected void gvLeave_RowCommand(
            object sender,
            GridViewCommandEventArgs e)
        {
            if (e.CommandName == "CancelLeave")
            {
                string leaveID =
                    e.CommandArgument.ToString();

                // Get driver ID for this leave
                DataTable dt = DBHelper.GetData(
                    @"SELECT DriverID FROM DriverLeave
              WHERE LeaveID = @ID",
                    new SqlParameter[]
                    {
                new SqlParameter("@ID", leaveID)
                    });

                if (dt.Rows.Count > 0)
                {
                    string driverID =
                        dt.Rows[0]["DriverID"].ToString();

                    // Cancel the leave
                    DBHelper.Execute(
                        @"UPDATE DriverLeave
                  SET Status = 'Cancelled'
                  WHERE LeaveID = @ID",
                        new SqlParameter[]
                        {
                    new SqlParameter("@ID", leaveID)
                        });

                    // Check if driver has any other
                    // active leave — if not restore
                    // status to Off Duty
                    DataTable active = DBHelper.GetData(
                        @"SELECT COUNT(*) AS Total
                  FROM DriverLeave
                  WHERE DriverID = @DriverID
                  AND Status = 'Approved'
                  AND LeaveEnd >= GETDATE()",
                        new SqlParameter[]
                        {
                    new SqlParameter("@DriverID",
                        driverID)
                        });

                    if (Convert.ToInt32(
                        active.Rows[0]["Total"]) == 0)
                    {
                        DBHelper.Execute(
                            @"UPDATE Driver
                      SET Status = 'Off Duty'
                      WHERE DriverID = @DriverID",
                            new SqlParameter[]
                            {
                        new SqlParameter(
                            "@DriverID", driverID)
                            });
                    }

                    lblLeaveMsg.Text =
                        "✅ Leave cancelled. " +
                        "Driver status restored.";
                }

                LoadLeaveTable();
                LoadDriverTable();
                LoadDropdowns();
            }
        }

        protected void btnAssignDriver_Click(object sender, EventArgs e)
        {
            if (ddlDriver.SelectedValue == "-- Select Driver --" ||
                ddlDriver.SelectedValue == "" ||
                ddlDriverRoute.SelectedValue == "-- Select Route --" ||
                ddlDriverRoute.SelectedValue == "" ||
                ddlShiftSlot.SelectedValue == "" ||
                txtShiftDate.Text.Trim() == "")
            {
                lblAssignMsg.Text = "⚠️ Please fill in all shift fields.";
                return;
            }

            DateTime shiftDate;
            if (!DateTime.TryParse(txtShiftDate.Text.Trim(), out shiftDate))
            {
                lblAssignMsg.Text = "⚠️ Please enter a valid shift date (e.g. 2026-11-10).";
                return;
            }

            // Split "05:00-13:30" into start ("05:00") and end ("13:30")
            string[] times = ddlShiftSlot.SelectedValue.Split('-');
            string shiftStart = times[0];
            string shiftEnd = times[1];

            try
            {
                SqlParameter[] p =
                {
            new SqlParameter("@DriverID", ddlDriver.SelectedValue),
            new SqlParameter("@RouteID", ddlDriverRoute.SelectedValue),
            new SqlParameter("@Date", shiftDate),
            new SqlParameter("@Start", shiftStart),
            new SqlParameter("@End", shiftEnd)
        };

                DBHelper.Execute(
                    @"INSERT INTO Shift (DriverID, RouteID, ShiftDate, ShiftStart, ShiftEnd)
              VALUES (@DriverID, @RouteID, @Date, @Start, @End)", p);

                // Update driver status to On Duty
                DBHelper.Execute(
                    @"UPDATE Driver SET Status='On Duty' WHERE DriverID=@DriverID",
                    new SqlParameter[] { new SqlParameter("@DriverID", ddlDriver.SelectedValue) });

                lblAssignMsg.Text = "✅ Shift (" + ddlShiftSlot.SelectedItem.Text + ") assigned to " +
                                    ddlDriver.SelectedItem.Text + " for " + shiftDate.ToString("dd MMM yyyy");

                txtShiftDate.Text = "";
                ddlShiftSlot.SelectedIndex = 0;

                LoadDriverTable();
            }
            catch (Exception ex)
            {
                lblAssignMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }
    }
}