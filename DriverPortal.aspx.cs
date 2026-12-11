using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechGurusGroup13
{
    public partial class DriverPortal : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "driver")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            lblDriverName.Text = Session["Username"].ToString();

            if (!IsPostBack)
            {
                LoadShift();
                LoadBus();
                LoadAssignedBusInfo(); // Auto-fills Fuel & Maintenance bus fields
                LoadDriverAlerts();    // Populates active service alerts
                LoadFuelHistory();
                LoadMyIssues();
                LoadVerifiedToday();
                LoadTripSection();
            }
        }

        // ── HELPER: GET LOGGED-IN DRIVER ID ───────────────────
        private string GetDriverID()
        {
            DataTable dt = DBHelper.GetData(
                "SELECT DriverID FROM Driver WHERE FullName = @N",
                new SqlParameter[] { new SqlParameter("@N", Session["Username"].ToString()) });

            return dt.Rows.Count > 0 ? dt.Rows[0]["DriverID"].ToString() : null;
        }

        // ── HELPER: GET TODAY'S ASSIGNED BUS ID ────────────────
        private string GetAssignedBusID()
        {
            string driverID = GetDriverID();
            if (driverID == null) return null;

            DataTable dt = DBHelper.GetData(
                @"SELECT b.BusID
                  FROM Bus b
                  INNER JOIN Route r ON b.BusID = r.BusID
                  INNER JOIN Shift s ON r.RouteID = s.RouteID
                  WHERE s.DriverID = @DriverID
                    AND CAST(s.ShiftDate AS DATE) = CAST(GETDATE() AS DATE)",
                new SqlParameter[] { new SqlParameter("@DriverID", driverID) });

            return dt.Rows.Count > 0 ? dt.Rows[0]["BusID"].ToString() : null;
        }

        // ── ALERTS & TICKET VERIFICATION ───────────────────────
        private void LoadDriverAlerts()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT AlertType, AlertMessage,
                         ISNULL(RouteID,'All Routes') AS RouteID
                  FROM ServiceAlerts
                  WHERE IsActive = 1
                  AND CAST(PostedOn AS DATE) = CAST(GETDATE() AS DATE)
                  ORDER BY PostedOn DESC");

            rptDriverAlerts.DataSource = dt;
            rptDriverAlerts.DataBind();

            lblNoDriverAlerts.Visible = (dt.Rows.Count == 0);
            rptDriverAlerts.Visible = (dt.Rows.Count > 0);
        }

        private void LoadVerifiedToday()
        {
            string driver = Session["Username"].ToString();

            DataTable dt = DBHelper.GetData(
                @"SELECT TicketID, PassengerName, RouteID, UsedOn
                  FROM Ticket
                  WHERE UsedByDriver = @Driver
                    AND CAST(UsedOn AS DATE) = CAST(GETDATE() AS DATE)
                  ORDER BY UsedOn DESC",
                new SqlParameter[]
                {
                    new SqlParameter("@Driver", driver)
                });

            gvVerifiedToday.DataSource = dt;
            gvVerifiedToday.DataBind();
        }

        protected void btnVerifyTicket_Click(object sender, EventArgs e)
        {
            lblVerifyErr.Text = "";
            pnlVerifyResult.Visible = false;
            pnlTicketValid.Visible = false;
            pnlTicketUsed.Visible = false;
            pnlTicketNotFound.Visible = false;
            pnlBoardConfirmed.Visible = false;

            string ticketNo = txtVerifyTicket.Text.Trim().ToUpper();

            if (ticketNo == "")
            {
                lblVerifyErr.Text = "⚠️ Please enter a ticket number.";
                return;
            }

            DataTable dt = DBHelper.GetData(
                @"SELECT TicketID, PassengerName, RouteID, TicketType,
                         Fare, PaymentMethod, IssueDateTime, IsUsed,
                         UsedOn, UsedByDriver
                  FROM Ticket
                  WHERE TicketID = @TID",
                new SqlParameter[]
                {
                    new SqlParameter("@TID", ticketNo)
                });

            pnlVerifyResult.Visible = true;

            if (dt.Rows.Count == 0)
            {
                pnlTicketNotFound.Visible = true;
                return;
            }

            DataRow r = dt.Rows[0];
            bool isUsed = Convert.ToBoolean(r["IsUsed"]);

            if (isUsed)
            {
                lblUTicketID.Text = r["TicketID"].ToString();
                lblUPassenger.Text = r["PassengerName"] == DBNull.Value ? "Unknown" : r["PassengerName"].ToString();
                lblUUsedOn.Text = r["UsedOn"] == DBNull.Value ? "—" : Convert.ToDateTime(r["UsedOn"]).ToString("dd MMM yyyy HH:mm");
                lblUDriver.Text = r["UsedByDriver"] == DBNull.Value ? "—" : r["UsedByDriver"].ToString();

                pnlTicketUsed.Visible = true;
                return;
            }

            lblVTicketID.Text = r["TicketID"].ToString();
            lblVPassenger.Text = r["PassengerName"] == DBNull.Value ? "Unknown" : r["PassengerName"].ToString();
            lblVRoute.Text = r["RouteID"].ToString();
            lblVType.Text = r["TicketType"].ToString();
            lblVPayment.Text = r["PaymentMethod"].ToString();
            lblVFare.Text = Convert.ToDecimal(r["Fare"]).ToString("N2");
            lblVIssued.Text = Convert.ToDateTime(r["IssueDateTime"]).ToString("dd MMM yyyy HH:mm");

            pnlTicketValid.Visible = true;

            Session["VerifyTicketID"] = ticketNo;
        }

        protected void btnMarkUsed_Click(object sender, EventArgs e)
        {
            if (Session["VerifyTicketID"] == null)
                return;

            string ticketNo = Session["VerifyTicketID"].ToString();
            string driver = Session["Username"].ToString();

            DBHelper.Execute(
                @"UPDATE Ticket
                  SET IsUsed = 1,
                      UsedOn = GETDATE(),
                      UsedByDriver = @Driver
                  WHERE TicketID = @TID",
                new SqlParameter[]
                {
                    new SqlParameter("@Driver", driver),
                    new SqlParameter("@TID", ticketNo),
                });

            Session.Remove("VerifyTicketID");

            lblBoardMsg.Text = "Ticket " + ticketNo + " marked as used. Passenger allowed to board.";

            pnlTicketValid.Visible = false;
            pnlBoardConfirmed.Visible = true;

            txtVerifyTicket.Text = "";
            LoadVerifiedToday();
        }

        protected void btnVerifyAnother_Click(object sender, EventArgs e)
        {
            pnlVerifyResult.Visible = false;
            pnlBoardConfirmed.Visible = false;
            txtVerifyTicket.Text = "";
        }

        // ── SHIFT & BUS ASSIGNMENTS ────────────────────────────
        private void LoadShift()
        {
            string driverID = GetDriverID();
            if (driverID == null)
            {
                gvShift.Visible = false;
                lblNoShift.Visible = true;
                return;
            }

            DataTable dt = DBHelper.GetData(
                @"SELECT s.RouteID, s.ShiftDate, s.ShiftStart, s.ShiftEnd
                  FROM Shift s
                  WHERE s.DriverID = @DriverID
                    AND CAST(s.ShiftDate AS DATE) = CAST(GETDATE() AS DATE)
                  ORDER BY s.ShiftStart",
                new SqlParameter[] { new SqlParameter("@DriverID", driverID) });

            if (dt.Rows.Count > 0)
            {
                gvShift.DataSource = dt;
                gvShift.DataBind();
                gvShift.Visible = true;
                lblNoShift.Visible = false;
            }
            else
            {
                gvShift.Visible = false;
                lblNoShift.Visible = true;
            }
        }

        private void LoadBus()
        {
            string driverID = GetDriverID();
            if (driverID == null)
            {
                gvBus.Visible = false;
                lblNoBus.Visible = true;
                return;
            }

            DataTable dt = DBHelper.GetData(
                @"SELECT b.BusID, b.Make, b.Model, b.Year, b.Capacity, b.Status
                  FROM Bus b
                  INNER JOIN Route r ON b.BusID = r.BusID
                  INNER JOIN Shift s ON r.RouteID = s.RouteID
                  WHERE s.DriverID = @DriverID
                    AND CAST(s.ShiftDate AS DATE) = CAST(GETDATE() AS DATE)",
                new SqlParameter[] { new SqlParameter("@DriverID", driverID) });

            if (dt.Rows.Count > 0)
            {
                gvBus.DataSource = dt;
                gvBus.DataBind();
                gvBus.Visible = true;
                lblNoBus.Visible = false;
            }
            else
            {
                gvBus.Visible = false;
                lblNoBus.Visible = true;
            }
        }

        private void LoadAssignedBusInfo()
        {
            string busID = GetAssignedBusID();
            if (!string.IsNullOrEmpty(busID))
            {
                txtFuelBus.Text = busID;
                txtMaintBus.Text = busID;
            }
            else
            {
                txtFuelBus.Text = "No Bus Assigned Today";
                txtMaintBus.Text = "No Bus Assigned Today";
            }
        }

        private void LoadFuelHistory()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT BusID, FuelDate, LitresFilled, CostPerLitre, StationName
                  FROM FuelLog
                  ORDER BY FuelDate DESC");

            gvFuelHistory.DataSource = dt;
            gvFuelHistory.DataBind();
        }

        private void LoadMyIssues()
        {
            string name = Session["Username"].ToString();

            DataTable dt = DBHelper.GetData(
                @"SELECT BusID, IssueType, Priority, DateReported, Status,
                         ISNULL(Notes,'—') AS Notes
                  FROM MaintenanceIssues
                  WHERE ReportedBy = @Name
                  ORDER BY DateReported DESC",
                new SqlParameter[]
                {
                    new SqlParameter("@Name", name)
                });

            gvMyIssues.DataSource = dt;
            gvMyIssues.DataBind();
        }

        // ── TRIP LOGGING ──────────────────────────────────────
        private void LoadTripSection()
        {
            string driverID = GetDriverID();
            if (driverID == null)
            {
                pnlTripStart.Visible = false;
                pnlTripActive.Visible = false;
                lblTripMsg.Text = "⚠️ No driver profile found for this account.";
                return;
            }

            DataTable active = DBHelper.GetData(
                @"SELECT t.TripNumber, t.StartTime, s.RouteID
                  FROM TripLog t 
                  JOIN Shift s ON s.ShiftID = t.ShiftID
                  WHERE s.DriverID = @D AND t.Status = 'In Progress'",
                new SqlParameter[] { new SqlParameter("@D", driverID) });

            bool running = active.Rows.Count > 0;
            pnlTripActive.Visible = running;
            pnlTripStart.Visible = !running;

            if (running)
            {
                lblActiveTrip.Text = "Trip " + active.Rows[0]["TripNumber"] +
                    " on route " + active.Rows[0]["RouteID"] + " started at " +
                    Convert.ToDateTime(active.Rows[0]["StartTime"]).ToString("HH:mm");
            }
            else
            {
                DataTable shifts = DBHelper.GetData(
                    @"SELECT s.ShiftID, s.RouteID + ' — ' + r.RouteName AS DisplayName
                      FROM Shift s 
                      JOIN Route r ON r.RouteID = s.RouteID
                      WHERE s.DriverID = @D
                        AND s.ShiftDate = CAST(GETDATE() AS DATE)
                      ORDER BY s.ShiftID",
                    new SqlParameter[] { new SqlParameter("@D", driverID) });

                ddlTripShift.DataSource = shifts;
                ddlTripShift.DataTextField = "DisplayName";
                ddlTripShift.DataValueField = "ShiftID";
                ddlTripShift.DataBind();
                btnStartTrip.Enabled = shifts.Rows.Count > 0;

                if (shifts.Rows.Count == 0)
                    lblTripMsg.Text = "ℹ️ You have no shift assigned for today. Please contact the administrator.";
            }

            gvTrips.DataSource = DBHelper.GetData(
                @"SELECT s.RouteID, t.TripNumber, t.StartTime, t.EndTime,
                         t.PassengersBoarded, t.Status
                  FROM TripLog t 
                  JOIN Shift s ON s.ShiftID = t.ShiftID
                  WHERE s.DriverID = @D
                    AND CAST(t.StartTime AS DATE) = CAST(GETDATE() AS DATE)
                  ORDER BY t.StartTime DESC",
                new SqlParameter[] { new SqlParameter("@D", driverID) });
            gvTrips.DataBind();
        }

        protected void btnStartTrip_Click(object sender, EventArgs e)
        {
            hfTripOpen.Value = "1";
            string driverID = GetDriverID();
            if (driverID == null || ddlTripShift.Items.Count == 0) return;

            int shiftID = int.Parse(ddlTripShift.SelectedValue);

            DataTable n = DBHelper.GetData(
                "SELECT COUNT(*) AS Total FROM TripLog WHERE ShiftID = @S",
                new SqlParameter[] { new SqlParameter("@S", shiftID) });
            int tripNo = Convert.ToInt32(n.Rows[0]["Total"]) + 1;

            DBHelper.Execute(
                "INSERT INTO TripLog (ShiftID, TripNumber) VALUES (@S, @N)",
                new SqlParameter[] {
                    new SqlParameter("@S", shiftID),
                    new SqlParameter("@N", tripNo) });

            DBHelper.Execute(
                "UPDATE Driver SET Status = 'On Duty' WHERE DriverID = @D",
                new SqlParameter[] { new SqlParameter("@D", driverID) });

            LoadTripSection();
            lblTripMsg.Text = "✅ Trip " + tripNo + " started. Drive safely.";
        }

        protected void btnEndTrip_Click(object sender, EventArgs e)
        {
            hfTripOpen.Value = "1";
            string driverID = GetDriverID();
            if (driverID == null) return;

            int pax;
            if (!int.TryParse(txtTripPassengers.Text.Trim(), out pax) || pax < 0 || pax > 500)
            {
                lblTripMsg.Text = "⚠️ Passengers boarded must be a whole number between 0 and 500.";
                return;
            }

            DataTable active = DBHelper.GetData(
                @"SELECT t.TripID 
                  FROM TripLog t
                  JOIN Shift s ON s.ShiftID = t.ShiftID
                  WHERE s.DriverID = @D AND t.Status = 'In Progress'",
                new SqlParameter[] { new SqlParameter("@D", driverID) });

            if (active.Rows.Count == 0)
            {
                LoadTripSection();
                return;
            }

            DBHelper.Execute(
                @"UPDATE TripLog
                  SET EndTime = GETDATE(), PassengersBoarded = @P, Status = 'Completed'
                  WHERE TripID = @T",
                new SqlParameter[] {
                    new SqlParameter("@P", pax),
                    new SqlParameter("@T", active.Rows[0]["TripID"]) });

            DBHelper.Execute(
                "UPDATE Driver SET Status = 'Off Duty' WHERE DriverID = @D AND Status = 'On Duty'",
                new SqlParameter[] { new SqlParameter("@D", driverID) });

            txtTripPassengers.Text = "";
            LoadTripSection();
            lblTripMsg.Text = "✅ Trip completed with " + pax + " passengers recorded.";
        }

        // ── FUEL LOGGING ───────────────────────────────────────
        protected void btnLogFuel_Click(object sender, EventArgs e)
        {
            string busID = GetAssignedBusID();
            if (string.IsNullOrEmpty(busID))
            {
                lblFuelMsg.Text = "⚠️ You do not have an assigned bus today to log fuel for.";
                return;
            }

            if (txtLitres.Text.Trim() == "")
            {
                lblFuelMsg.Text = "⚠️ Litres filled is required.";
                return;
            }

            decimal litres;
            if (!decimal.TryParse(txtLitres.Text.Trim(), out litres) || litres <= 0)
            {
                lblFuelMsg.Text = "⚠️ Litres must be a number greater than 0.";
                return;
            }

            decimal costPerL = 0;
            if (txtCostPerLitre.Text.Trim() != "" &&
                (!decimal.TryParse(txtCostPerLitre.Text.Trim(), out costPerL) || costPerL <= 0))
            {
                lblFuelMsg.Text = "⚠️ Cost per litre must be a number greater than 0.";
                return;
            }

            if (txtOdometer.Text.Trim() == "")
            {
                lblFuelMsg.Text = "⚠️ Odometer reading is required.";
                return;
            }

            int odo;
            if (!int.TryParse(txtOdometer.Text.Trim(), out odo) || odo <= 0)
            {
                lblFuelMsg.Text = "⚠️ Odometer reading must be a whole number greater than 0.";
                return;
            }

            if (txtStation.Text.Trim() == "")
            {
                lblFuelMsg.Text = "⚠️ Fuel station name is required.";
                return;
            }

            if (txtFuelDate.Text.Trim() == "")
            {
                lblFuelMsg.Text = "⚠️ Date is required.";
                return;
            }

            DateTime fuelDate;
            if (!DateTime.TryParse(txtFuelDate.Text.Trim(), out fuelDate))
            {
                lblFuelMsg.Text = "⚠️ Please enter a valid date.";
                return;
            }

            if (fuelDate > DateTime.Today)
            {
                lblFuelMsg.Text = "⚠️ Fuel date cannot be in the future.";
                return;
            }

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@BusID", busID),
                    new SqlParameter("@Date", fuelDate),
                    new SqlParameter("@Litres", litres),
                    new SqlParameter("@Cost", costPerL),
                    new SqlParameter("@Odo", odo),
                    new SqlParameter("@Station", txtStation.Text.Trim())
                };

                DBHelper.Execute(
                    @"INSERT INTO FuelLog
                      (BusID, FuelDate, LitresFilled, CostPerLitre, OdometerReading, StationName)
                      VALUES
                      (@BusID, @Date, @Litres, @Cost, @Odo, @Station)", p);

                lblFuelMsg.Text = "✅ Fuel log submitted for assigned bus " + busID;

                txtLitres.Text = "";
                txtCostPerLitre.Text = "";
                txtOdometer.Text = "";
                txtStation.Text = "";
                txtFuelDate.Text = "";

                LoadFuelHistory();
            }
            catch (Exception ex)
            {
                lblFuelMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }

        // ── MAINTENANCE REPORTING ──────────────────────────────
        protected void btnReportIssue_Click(object sender, EventArgs e)
        {
            string busID = GetAssignedBusID();
            if (string.IsNullOrEmpty(busID))
            {
                lblIssueMsg.Text = "⚠️ You do not have an assigned bus today to report an issue for.";
                return;
            }

            if (txtIssueDate.Text.Trim() == "")
            {
                lblIssueMsg.Text = "⚠️ Please enter a date.";
                return;
            }

            DateTime issueDate;
            if (!DateTime.TryParse(txtIssueDate.Text.Trim(), out issueDate))
            {
                lblIssueMsg.Text = "⚠️ Please enter a valid date.";
                return;
            }

            if (issueDate > DateTime.Today)
            {
                lblIssueMsg.Text = "⚠️ Date cannot be in the future.";
                return;
            }

            string priority = ddlIssuePriority.SelectedValue;

            try
            {
                DBHelper.Execute(
                    @"INSERT INTO MaintenanceIssues
                      (BusID, ReportedBy, IssueType, Priority, DateReported, Notes)
                      VALUES
                      (@BusID, @By, @Type, @Priority, @Date, @Notes)",
                    new SqlParameter[]
                    {
                        new SqlParameter("@BusID", busID),
                        new SqlParameter("@By", Session["Username"].ToString()),
                        new SqlParameter("@Type", ddlIssueType.SelectedValue),
                        new SqlParameter("@Priority", priority),
                        new SqlParameter("@Date", issueDate),
                        new SqlParameter("@Notes", txtIssueNotes.Text.Trim() == "" ? (object)DBNull.Value : txtIssueNotes.Text.Trim())
                    });

                if (priority == "High")
                {
                    DBHelper.Execute(
                        @"UPDATE Bus SET Status = 'Maintenance' WHERE BusID = @BusID",
                        new SqlParameter[] { new SqlParameter("@BusID", busID) });
                }

                lblIssueMsg.Text = "✅ Issue reported for " + busID + " — " + ddlIssueType.SelectedValue + "." +
                                    (priority == "High" ? " Bus flagged as Maintenance." : " Admin has been notified.");

                txtIssueDate.Text = "";
                txtIssueNotes.Text = "";

                LoadMyIssues();
            }
            catch (Exception ex)
            {
                lblIssueMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }
    }
}