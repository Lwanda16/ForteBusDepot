using System;
using System.Data;
using System.Data.SqlClient;

namespace TechGurusGroup13
{
    public partial class ManageBus : System.Web.UI.Page
    {
        protected void Page_Load(
            object sender, EventArgs e)
        {
            if (Session["Role"] == null ||
                Session["Role"].ToString() != "admin")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadFleetTable();
                LoadBusDropdowns();
                LoadStatCards();
            }
        }

        // ── LOAD FLEET TABLE ──────────────────────────────
        private void LoadFleetTable()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT b.BusID, b.Make, b.Model,
                         b.Year, b.Capacity, b.Status,
                         ISNULL(r.RouteID,'—')
                             AS AssignedRoute
                  FROM Bus b
                  LEFT JOIN Route r
                    ON b.BusID = r.BusID
                  ORDER BY b.BusID");

            gvFleet.DataSource = dt;
            gvFleet.DataBind();
        }

        // ── LOAD STAT CARDS ───────────────────────────────
        private void LoadStatCards()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT
                    COUNT(*) AS Total,
                    SUM(CASE WHEN Status='Active'
                        THEN 1 ELSE 0 END) AS Active,
                    SUM(CASE WHEN Status='Maintenance'
                        THEN 1 ELSE 0 END) AS InMaint,
                    SUM(CASE WHEN Status='Overdue Service'
                        THEN 1 ELSE 0 END) AS Overdue
                  FROM Bus");

            if (dt.Rows.Count > 0)
            {
                lblTotal.Text =
                    dt.Rows[0]["Total"].ToString();
                lblActive.Text =
                    dt.Rows[0]["Active"].ToString();
                lblMaint.Text =
                    dt.Rows[0]["InMaint"].ToString();
                lblOverdue.Text =
                    dt.Rows[0]["Overdue"].ToString();
            }
        }

        // ── LOAD BUS DROPDOWNS ────────────────────────────
        private void LoadBusDropdowns()
        {
            DataTable dt = DBHelper.GetData(
                "SELECT BusID FROM Bus ORDER BY BusID");

            ddlUpdateBus.DataSource = dt;
            ddlUpdateBus.DataTextField = "BusID";
            ddlUpdateBus.DataValueField = "BusID";
            ddlUpdateBus.DataBind();
            ddlUpdateBus.Items.Insert(
                0, "-- Select Bus --");

            ddlDeleteBus.DataSource = dt;
            ddlDeleteBus.DataTextField = "BusID";
            ddlDeleteBus.DataValueField = "BusID";
            ddlDeleteBus.DataBind();
            ddlDeleteBus.Items.Insert(
                0, "-- Select Bus --");
        }

        // ── ADD BUS ───────────────────────────────────────
        protected void btnAddBus_Click(
            object sender, EventArgs e)
        {
            if (txtRegNo.Text.Trim() == "" ||
                txtModel.Text.Trim() == "" ||
                txtYear.Text.Trim() == "" ||
                txtCapacity.Text.Trim() == "")
            {
                lblAddMsg.Text =
                    "⚠️ All fields are required.";
                return;
            }

            // Reg number format FB-XXX
            if (!System.Text.RegularExpressions
                .Regex.IsMatch(
                    txtRegNo.Text.Trim().ToUpper(),
                    @"^FB-\d{3}$"))
            {
                lblAddMsg.Text =
                    "⚠️ Registration number must " +
                    "follow the format FB-XXX " +
                    "(e.g. FB-025).";
                return;
            }

            // Year validation
            int busYear;
            if (!int.TryParse(
                    txtYear.Text.Trim(), out busYear)
                || busYear < 1990
                || busYear > 2030)
            {
                lblAddMsg.Text =
                    "⚠️ Year must be between " +
                    "1990 and 2030.";
                return;
            }

            // Capacity validation
            int busCap;
            if (!int.TryParse(
                    txtCapacity.Text.Trim(), out busCap)
                || busCap < 1
                || busCap > 150)
            {
                lblAddMsg.Text =
                    "⚠️ Capacity must be between " +
                    "1 and 150.";
                return;
            }

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@BusID",
                        txtRegNo.Text.Trim().ToUpper()),
                    new SqlParameter("@Make",
                        ddlMake.SelectedValue),
                    new SqlParameter("@Model",
                        txtModel.Text.Trim()),
                    new SqlParameter("@Year",
                        busYear),
                    new SqlParameter("@Capacity",
                        busCap),
                    new SqlParameter("@Status",
                        ddlStatus.SelectedValue),
                    new SqlParameter("@Depot",
                        "Main Depot"),
                };

                DBHelper.Execute(
                    @"INSERT INTO Bus
                      (BusID, Make, Model, Year,
                       Capacity, Status, DepotLocation)
                      VALUES
                      (@BusID, @Make, @Model, @Year,
                       @Capacity, @Status, @Depot)",
                    p);

                lblAddMsg.Text =
                    "✅ Bus " +
                    txtRegNo.Text.Trim().ToUpper() +
                    " added successfully.";

                txtRegNo.Text = "";
                txtModel.Text = "";
                txtYear.Text = "";
                txtCapacity.Text = "";

                LoadFleetTable();
                LoadBusDropdowns();
                LoadStatCards();
            }
            catch (Exception ex)
            {
                if (ex.Message.Contains("PRIMARY KEY"))
                    lblAddMsg.Text =
                        "⚠️ Bus ID " +
                        txtRegNo.Text +
                        " already exists.";
                else
                    lblAddMsg.Text =
                        "⚠️ Error: " + ex.Message;
            }
        }

        // ── UPDATE BUS STATUS ─────────────────────────────
        protected void btnUpdateBus_Click(
            object sender, EventArgs e)
        {
            if (ddlUpdateBus.SelectedValue ==
                    "-- Select Bus --")
            {
                lblUpdateMsg.Text =
                    "⚠️ Please select a bus.";
                return;
            }

            try
            {
                string newStatus =
                    ddlUpdateStatus.SelectedValue;
                string busID =
                    ddlUpdateBus.SelectedValue;

                // Update bus status
                DBHelper.Execute(
                    @"UPDATE Bus
                      SET Status = @Status
                      WHERE BusID = @BusID",
                    new SqlParameter[]
                    {
                        new SqlParameter(
                            "@Status", newStatus),
                        new SqlParameter(
                            "@BusID", busID),
                    });

                lblUpdateMsg.Text =
                    "✅ Bus " + busID +
                    " updated to " + newStatus + ".";

                // ── MAINTENANCE RESTRICTION ───────────────
                // If bus is taken off road remove it
                // from any route it is assigned to
                if (newStatus == "Out of Service" ||
                    newStatus == "Maintenance" ||
                    newStatus == "Overdue Service")
                {
                    DBHelper.Execute(
                        @"UPDATE Route
                          SET BusID = NULL
                          WHERE BusID = @BusID",
                        new SqlParameter[]
                        {
                            new SqlParameter(
                                "@BusID", busID)
                        });

                    lblUpdateMsg.Text +=
                        " Bus automatically " +
                        "unassigned from its route.";
                }

                LoadFleetTable();
                LoadStatCards();
            }
            catch (Exception ex)
            {
                lblUpdateMsg.Text =
                    "⚠️ Error: " + ex.Message;
            }
        }

        // ── DELETE BUS ────────────────────────────────────
        protected void btnDeleteBus_Click(
            object sender, EventArgs e)
        {
            if (ddlDeleteBus.SelectedValue ==
                    "-- Select Bus --")
            {
                lblDeleteMsg.Text =
                    "⚠️ Please select a bus to delete.";
                return;
            }

            if (txtConfirmDelete.Text.Trim()
                    .ToUpper() != "DELETE")
            {
                lblDeleteMsg.Text =
                    "⚠️ Please type DELETE to confirm.";
                return;
            }

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@BusID",
                        ddlDeleteBus.SelectedValue)
                };

                DBHelper.Execute(
                    "DELETE FROM Bus WHERE BusID=@BusID",
                    p);

                lblDeleteMsg.Text =
                    "✅ Bus " +
                    ddlDeleteBus.SelectedValue +
                    " removed from fleet.";

                txtConfirmDelete.Text = "";
                LoadFleetTable();
                LoadBusDropdowns();
                LoadStatCards();
            }
            catch (Exception ex)
            {
                if (ex.Message.Contains("REFERENCE"))
                    lblDeleteMsg.Text =
                        "⚠️ Cannot delete — this bus " +
                        "has linked records. Set its " +
                        "status to Out of Service instead.";
                else
                    lblDeleteMsg.Text =
                        "⚠️ Error: " + ex.Message;
            }
        }
    }
}