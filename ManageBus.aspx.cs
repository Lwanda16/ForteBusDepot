using System;
using System.Data;
using System.Data.SqlClient;

namespace TechGurusGroup13
{
    public partial class ManageBus : System.Web.UI.Page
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
                LoadFleetTable();
                LoadBusDropdowns();
                LoadStatCards();
            }
        }

        // ── LOAD FLEET TABLE FROM DATABASE ────────────────
        private void LoadFleetTable()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT b.BusID, b.Make, b.Model, b.Year,
                         b.Capacity, b.Status,
                         ISNULL(r.RouteID, '—') AS AssignedRoute
                  FROM Bus b
                  LEFT JOIN Route r ON b.BusID = r.BusID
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
                lblTotal.Text = dt.Rows[0]["Total"].ToString();
                lblActive.Text = dt.Rows[0]["Active"].ToString();
                lblMaint.Text = dt.Rows[0]["InMaint"].ToString();
                lblOverdue.Text = dt.Rows[0]["Overdue"].ToString();
            }
        }

        // ── LOAD BUS DROPDOWNS FOR UPDATE/DELETE ──────────
        private void LoadBusDropdowns()
        {
            DataTable dt = DBHelper.GetData(
                "SELECT BusID FROM Bus ORDER BY BusID");

            ddlUpdateBus.DataSource = dt;
            ddlUpdateBus.DataTextField = "BusID";
            ddlUpdateBus.DataValueField = "BusID";
            ddlUpdateBus.DataBind();
            ddlUpdateBus.Items.Insert(0, "-- Select Bus --");

            ddlDeleteBus.DataSource = dt;
            ddlDeleteBus.DataTextField = "BusID";
            ddlDeleteBus.DataValueField = "BusID";
            ddlDeleteBus.DataBind();
            ddlDeleteBus.Items.Insert(0, "-- Select Bus --");
        }

        // ── ADD BUS ───────────────────────────────────────
        protected void btnAddBus_Click(object sender, EventArgs e)
        {
            if (txtRegNo.Text.Trim() == "" ||
                txtModel.Text.Trim() == "" ||
                txtYear.Text.Trim() == "" ||
                txtCapacity.Text.Trim() == "")
            {
                lblAddMsg.Text = "⚠️ Please fill in all fields.";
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
                        int.Parse(txtYear.Text.Trim())),
                    new SqlParameter("@Capacity",
                        int.Parse(txtCapacity.Text.Trim())),
                    new SqlParameter("@Status",
                        ddlStatus.SelectedValue),
                    new SqlParameter("@Depot",
                        "Main Depot"),
                };

                DBHelper.Execute(
                    @"INSERT INTO Bus 
                      (BusID,Make,Model,Year,
                       Capacity,Status,DepotLocation)
                      VALUES 
                      (@BusID,@Make,@Model,@Year,
                       @Capacity,@Status,@Depot)", p);

                lblAddMsg.Text = "✅ Bus " +
                    txtRegNo.Text.Trim().ToUpper() +
                    " added successfully.";

                // Clear form
                txtRegNo.Text = "";
                txtModel.Text = "";
                txtYear.Text = "";
                txtCapacity.Text = "";

                // Reload table
                LoadFleetTable();
                LoadBusDropdowns();
                LoadStatCards();
            }
            catch (Exception ex)
            {
                if (ex.Message.Contains("PRIMARY KEY"))
                    lblAddMsg.Text = "⚠️ Bus ID " +
                        txtRegNo.Text + " already exists.";
                else
                    lblAddMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }

        // ── UPDATE BUS ────────────────────────────────────
        protected void btnUpdateBus_Click(object sender, EventArgs e)
        {
            if (ddlUpdateBus.SelectedValue == "-- Select Bus --")
            {
                lblUpdateMsg.Text = "⚠️ Please select a bus.";
                return;
            }

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@Status",
                        ddlUpdateStatus.SelectedValue),
                    new SqlParameter("@BusID",
                        ddlUpdateBus.SelectedValue),
                };

                DBHelper.Execute(
                    @"UPDATE Bus SET Status=@Status 
                      WHERE BusID=@BusID", p);

                lblUpdateMsg.Text = "✅ Bus " +
                    ddlUpdateBus.SelectedValue +
                    " updated to " +
                    ddlUpdateStatus.SelectedValue;

                LoadFleetTable();
                LoadStatCards();
            }
            catch (Exception ex)
            {
                lblUpdateMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }

        // ── DELETE BUS ────────────────────────────────────
        protected void btnDeleteBus_Click(object sender, EventArgs e)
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

            // Reg number format — must start with FB-
            if (!System.Text.RegularExpressions.Regex.IsMatch(
                txtRegNo.Text.Trim().ToUpper(),
                @"^FB-\d{3}$"))
            {
                lblAddMsg.Text =
                    "⚠️ Registration number must follow the " +
                    "format FB-XXX (e.g. FB-025).";
                return;
            }

            // Year must be a valid number
            int busYear;
            if (!int.TryParse(txtYear.Text.Trim(), out busYear)
                || busYear < 1990 || busYear > 2030)
            {
                lblAddMsg.Text =
                    "⚠️ Year must be a number between 1990 and 2030.";
                return;
            }

            // Capacity must be a valid number
            int busCap;
            if (!int.TryParse(txtCapacity.Text.Trim(), out busCap)
                || busCap < 1 || busCap > 150)
            {
                lblAddMsg.Text =
                    "⚠️ Capacity must be a number between 1 and 150.";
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
                    "DELETE FROM Bus WHERE BusID=@BusID", p);

                lblDeleteMsg.Text = "✅ Bus " +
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
                        "⚠️ Cannot delete — this bus is " +
                        "assigned to a route or has records. " +
                        "Update its status to Out of Service instead.";
                else
                    lblDeleteMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }
    }
}