using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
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
            if (Session["Role"] == null ||
                Session["Role"].ToString() != "driver")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            lblDriverName.Text = Session["Username"].ToString();

            if (!IsPostBack)
            {
                LoadShift();
                LoadBus();
                LoadBusDropdowns();
                LoadFuelHistory();
            }
        }

        private void LoadShift()
        {
            // Show today's shift for this driver username
            DataTable dt = DBHelper.GetData(
                @"SELECT s.RouteID, s.ShiftDate,
                         s.ShiftStart, s.ShiftEnd
                  FROM Shift s
                  INNER JOIN Driver d 
                    ON s.DriverID = d.DriverID
                  WHERE CAST(s.ShiftDate AS DATE) = 
                        CAST(GETDATE() AS DATE)
                  ORDER BY s.ShiftStart");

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
            DataTable dt = DBHelper.GetData(
                @"SELECT b.BusID, b.Make, b.Model,
                         b.Year, b.Capacity, b.Status
                  FROM Bus b
                  INNER JOIN Route r ON b.BusID = r.BusID
                  INNER JOIN Shift s ON r.RouteID = s.RouteID
                  INNER JOIN Driver d ON s.DriverID = d.DriverID
                  WHERE CAST(s.ShiftDate AS DATE) = 
                        CAST(GETDATE() AS DATE)");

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

        private void LoadBusDropdowns()
        {
            DataTable dt = DBHelper.GetData(
                "SELECT BusID FROM Bus ORDER BY BusID");

            ddlFuelBus.DataSource = dt;
            ddlFuelBus.DataTextField = "BusID";
            ddlFuelBus.DataValueField = "BusID";
            ddlFuelBus.DataBind();
            ddlFuelBus.Items.Insert(0, "-- Select Bus --");

            ddlMaintBus.DataSource = dt;
            ddlMaintBus.DataTextField = "BusID";
            ddlMaintBus.DataValueField = "BusID";
            ddlMaintBus.DataBind();
            ddlMaintBus.Items.Insert(0, "-- Select Bus --");
        }

        private void LoadFuelHistory()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT BusID, FuelDate, LitresFilled,
                         CostPerLitre, StationName
                  FROM FuelLog
                  ORDER BY FuelDate DESC");

            gvFuelHistory.DataSource = dt;
            gvFuelHistory.DataBind();
        }

        protected void btnTripAction_Click(object sender, EventArgs e)
        {
            if (txtTripNo.Text.Trim() == "")
            {
                lblTripMsg.Text =
                    "⚠️ Please enter a trip number.";
                return;
            }
            lblTripMsg.Text = "✅ " +
                ddlTripAction.SelectedValue +
                " recorded for " + txtTripNo.Text;
            txtTripNo.Text = "";
            txtBoarded.Text = "";
            txtAlighted.Text = "";
        }

        protected void btnLogFuel_Click(object sender, EventArgs e)
        {
            if (ddlFuelBus.SelectedValue == "-- Select Bus --")
            {
                lblFuelMsg.Text =
                    "⚠️ Please select a bus.";
                return;
            }
            if (txtLitres.Text.Trim() == "")
            {
                lblFuelMsg.Text =
                    "⚠️ Litres filled is required.";
                return;
            }

            decimal litres;
            if (!decimal.TryParse(txtLitres.Text.Trim(),
                out litres) || litres <= 0)
            {
                lblFuelMsg.Text =
                    "⚠️ Litres must be a number greater than 0.";
                return;
            }

            decimal costPerL = 0;
            if (txtCostPerLitre.Text.Trim() != "" &&
                (!decimal.TryParse(txtCostPerLitre.Text.Trim(),
                    out costPerL) || costPerL <= 0))
            {
                lblFuelMsg.Text =
                    "⚠️ Cost per litre must be a number " +
                    "greater than 0.";
                return;
            }

            if (txtOdometer.Text.Trim() == "")
            {
                lblFuelMsg.Text =
                    "⚠️ Odometer reading is required.";
                return;
            }

            int odo;
            if (!int.TryParse(txtOdometer.Text.Trim(), out odo)
                || odo <= 0)
            {
                lblFuelMsg.Text =
                    "⚠️ Odometer reading must be a whole number " +
                    "greater than 0.";
                return;
            }

            if (txtStation.Text.Trim() == "")
            {
                lblFuelMsg.Text =
                    "⚠️ Fuel station name is required.";
                return;
            }

            if (txtFuelDate.Text.Trim() == "")
            {
                lblFuelMsg.Text =
                    "⚠️ Date is required.";
                return;
            }

            DateTime fuelDate;
            if (!DateTime.TryParse(txtFuelDate.Text.Trim(),
                out fuelDate))
            {
                lblFuelMsg.Text =
                    "⚠️ Please enter a valid date.";
                return;
            }

            if (fuelDate > DateTime.Today)
            {
                lblFuelMsg.Text =
                    "⚠️ Fuel date cannot be in the future.";
                return;
            }

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@BusID",
                        ddlFuelBus.SelectedValue),
                    new SqlParameter("@Date",
                        DateTime.Parse(txtFuelDate.Text.Trim())),
                    new SqlParameter("@Litres",
                        decimal.Parse(txtLitres.Text.Trim())),
                    new SqlParameter("@Cost",
                        decimal.Parse(
                            txtCostPerLitre.Text.Trim() == ""
                            ? "0" : txtCostPerLitre.Text.Trim())),
                    new SqlParameter("@Odo",
                        int.Parse(txtOdometer.Text.Trim())),
                    new SqlParameter("@Station",
                        txtStation.Text.Trim()),
                };

                DBHelper.Execute(
                    @"INSERT INTO FuelLog
                      (BusID,FuelDate,LitresFilled,
                       CostPerLitre,OdometerReading,StationName)
                      VALUES
                      (@BusID,@Date,@Litres,
                       @Cost,@Odo,@Station)", p);

                lblFuelMsg.Text = "✅ Fuel log submitted for " +
                    ddlFuelBus.SelectedValue;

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

        protected void btnReportIssue_Click(object sender, EventArgs e)
        {
            if (ddlMaintBus.SelectedValue == "-- Select Bus --" ||
                txtIssueDate.Text.Trim() == "")
            {
                lblIssueMsg.Text =
                    "⚠️ Please select a bus and date.";
                return;
            }

            try
            {
                string newStatus =
                    ddlIssuePriority.SelectedValue
                        .Contains("High")
                    ? "Maintenance" : "Active";

                DBHelper.Execute(
                    @"UPDATE Bus SET Status=@Status 
                      WHERE BusID=@BusID",
                    new SqlParameter[]
                    {
                        new SqlParameter("@Status", newStatus),
                        new SqlParameter("@BusID",
                            ddlMaintBus.SelectedValue),
                    });

                lblIssueMsg.Text = "✅ Issue reported for " +
                    ddlMaintBus.SelectedValue + " — " +
                    ddlIssueType.SelectedValue;

                txtIssueDate.Text = "";
            }
            catch (Exception ex)
            {
                lblIssueMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }
    }
}