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
            // Load drivers for assign dropdown
            DataTable dtD = DBHelper.GetData(
                @"SELECT DriverID + ' – ' + FullName AS Label,
                         DriverID AS Value
                  FROM Driver ORDER BY DriverID");

            ddlDriver.DataSource = dtD;
            ddlDriver.DataTextField = "Label";
            ddlDriver.DataValueField = "Value";
            ddlDriver.DataBind();
            ddlDriver.Items.Insert(0, "-- Select Driver --");

            // Load routes for assign dropdown
            DataTable dtR = DBHelper.GetData(
                "SELECT RouteID FROM Route ORDER BY RouteID");

            ddlDriverRoute.DataSource = dtR;
            ddlDriverRoute.DataTextField = "RouteID";
            ddlDriverRoute.DataValueField = "RouteID";
            ddlDriverRoute.DataBind();
            ddlDriverRoute.Items.Insert(0, "-- Select Route --");

            // Load buses
            DataTable dtB = DBHelper.GetData(
                @"SELECT BusID FROM Bus 
                  WHERE Status='Active' ORDER BY BusID");

            ddlDriverBus.DataSource = dtB;
            ddlDriverBus.DataTextField = "BusID";
            ddlDriverBus.DataValueField = "BusID";
            ddlDriverBus.DataBind();
            ddlDriverBus.Items.Insert(0, "-- Select Bus --");
        }

        protected void btnRegDriver_Click(object sender, EventArgs e)
        {
            if (txtDriverID.Text.Trim() == "" ||
              txtDriverName.Text.Trim() == "" ||
                   txtPhone.Text.Trim() == "" ||
                txtHireDate.Text.Trim() == "" ||
                  txtExpiry.Text.Trim() == "")
            {
                lblRegMsg.Text =
                    "⚠️ All fields are required.";
                return;
            }

            // Driver ID format — must start with D
            if (!System.Text.RegularExpressions.Regex.IsMatch(
                txtDriverID.Text.Trim().ToUpper(),
                @"^D\d{3}$"))
            {
                lblRegMsg.Text =
                    "⚠️ Driver ID must follow the format DXXX " +
                    "(e.g. D032).";
                return;
            }

            // Full name — at least 2 words
            if (!System.Text.RegularExpressions.Regex.IsMatch(
                txtDriverName.Text.Trim(),
                @"^[a-zA-Z]+(\s[a-zA-Z.]+)+$"))
            {
                lblRegMsg.Text =
                    "⚠️ Please enter a full name " +
                    "(first and last name).";
                return;
            }

            // Phone — 10 digits
            string dPhone = txtPhone.Text.Trim()
                .Replace(" ", "").Replace("-", "");
            if (!System.Text.RegularExpressions.Regex.IsMatch(
                dPhone, @"^\d{10}$"))
            {
                lblRegMsg.Text =
                    "⚠️ Phone number must be 10 digits.";
                return;
            }

            // Hire date — valid date and not in future
            DateTime hireDate;
            if (!DateTime.TryParse(txtHireDate.Text.Trim(),
                out hireDate))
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

            // Licence expiry — valid date and must be in future
            DateTime expiry;
            if (!DateTime.TryParse(txtExpiry.Text.Trim(),
                out expiry))
            {
                lblRegMsg.Text =
                    "⚠️ Licence expiry must be a valid date " +
                    "(e.g. 2027-06-30).";
                return;
            }
            if (expiry <= DateTime.Today)
            {
                lblRegMsg.Text =
                    "⚠️ Licence expiry date must be in the future. " +
                    "An expired licence cannot be registered.";
                return;
            }

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@DriverID",
                        txtDriverID.Text.Trim().ToUpper()),
                    new SqlParameter("@FullName",
                        txtDriverName.Text.Trim()),
                    new SqlParameter("@Licence",
                        ddlLicence.SelectedValue),
                    new SqlParameter("@Expiry",
                        DateTime.Parse(txtExpiry.Text.Trim())),
                    new SqlParameter("@Phone",
                        txtPhone.Text.Trim()),
                    new SqlParameter("@HireDate",
                        DateTime.Parse(txtHireDate.Text.Trim())),
                    new SqlParameter("@Status",
                        "Off Duty"),
                };

                DBHelper.Execute(
                    @"INSERT INTO Driver
                      (DriverID,FullName,LicenceCode,
                       LicenceExpiry,Phone,HireDate,Status)
                      VALUES
                      (@DriverID,@FullName,@Licence,
                       @Expiry,@Phone,@HireDate,@Status)", p);

                lblRegMsg.Text = "✅ Driver " +
                    txtDriverName.Text.Trim() +
                    " registered successfully.";

                txtDriverID.Text = "";
                txtDriverName.Text = "";
                txtPhone.Text = "";
                txtHireDate.Text = "";
                txtExpiry.Text = "";

                LoadDriverTable();
                LoadDropdowns();
            }
            catch (Exception ex)
            {
                if (ex.Message.Contains("PRIMARY KEY"))
                    lblRegMsg.Text =
                        "⚠️ Driver ID already exists.";
                else
                    lblRegMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }

        protected void btnAssignDriver_Click(object sender, EventArgs e)
        {
            if (ddlDriver.SelectedValue == "-- Select Driver --" ||
                ddlDriverRoute.SelectedValue == "-- Select Route --" ||
                txtShiftDate.Text.Trim() == "" ||
                txtShiftStart.Text.Trim() == "" ||
                txtShiftEnd.Text.Trim() == "")
            {
                lblAssignMsg.Text =
                    "⚠️ Please fill in all shift fields.";
                return;
            }

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@DriverID",
                        ddlDriver.SelectedValue),
                    new SqlParameter("@RouteID",
                        ddlDriverRoute.SelectedValue),
                    new SqlParameter("@Date",
                        DateTime.Parse(txtShiftDate.Text.Trim())),
                    new SqlParameter("@Start",
                        txtShiftStart.Text.Trim()),
                    new SqlParameter("@End",
                        txtShiftEnd.Text.Trim()),
                };

                DBHelper.Execute(
                    @"INSERT INTO Shift
                      (DriverID,RouteID,ShiftDate,
                       ShiftStart,ShiftEnd)
                      VALUES
                      (@DriverID,@RouteID,@Date,
                       @Start,@End)", p);

                // Update driver status to On Duty
                DBHelper.Execute(
                    @"UPDATE Driver SET Status='On Duty'
                      WHERE DriverID=@DriverID",
                    new SqlParameter[]
                    {
                        new SqlParameter("@DriverID",
                            ddlDriver.SelectedValue)
                    });

                lblAssignMsg.Text = "✅ Shift assigned for " +
                    ddlDriver.SelectedValue +
                    " on route " +
                    ddlDriverRoute.SelectedValue;

                txtShiftDate.Text = "";
                txtShiftStart.Text = "";
                txtShiftEnd.Text = "";

                LoadDriverTable();
            }
            catch (Exception ex)
            {
                lblAssignMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }
    }
}