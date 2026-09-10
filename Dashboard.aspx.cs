using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechGurusGroup13
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null ||
                Session["Role"].ToString() != "admin")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            lblWelcome.Text = Session["Username"].ToString();
            lblDate.Text = DateTime.Now.ToString(
                "dddd, dd MMMM yyyy");

            LoadStats();
            LoadAlerts();
        }

        private void LoadStats()
        {
            // Fleet counts
            DataTable buses = DBHelper.GetData(
                @"SELECT 
                    COUNT(*) AS Total,
                    SUM(CASE WHEN Status='Active' 
                        THEN 1 ELSE 0 END) AS Active,
                    SUM(CASE WHEN Status='Maintenance' 
                        THEN 1 ELSE 0 END) AS Maint,
                    SUM(CASE WHEN Status='Overdue Service' 
                        THEN 1 ELSE 0 END) AS Overdue
                  FROM Bus");

            if (buses.Rows.Count > 0)
            {
                lblTotalFleet.Text =
                    buses.Rows[0]["Total"].ToString();
                lblActiveBuses.Text =
                    buses.Rows[0]["Active"].ToString();
                lblMaintBuses.Text =
                    buses.Rows[0]["Maint"].ToString();
                lblSumTotal.Text =
                    buses.Rows[0]["Total"].ToString();
                lblSumActive.Text =
                    buses.Rows[0]["Active"].ToString();
                lblSumMaint.Text =
                    buses.Rows[0]["Maint"].ToString();
                lblSumOverdue.Text =
                    buses.Rows[0]["Overdue"].ToString();
            }

            // Route count
            DataTable routes = DBHelper.GetData(
                "SELECT COUNT(*) AS Total FROM Route");
            if (routes.Rows.Count > 0)
            {
                lblTotalRoutes.Text =
                    routes.Rows[0]["Total"].ToString();
                lblSumRoutes.Text =
                    routes.Rows[0]["Total"].ToString();
            }

            // Driver count
            DataTable drivers = DBHelper.GetData(
                "SELECT COUNT(*) AS Total FROM Driver");
            if (drivers.Rows.Count > 0)
            {
                lblTotalDrivers.Text =
                    drivers.Rows[0]["Total"].ToString();
                lblSumDrivers.Text =
                    drivers.Rows[0]["Total"].ToString();
            }

            // Overdue maintenance count
            DataTable maint = DBHelper.GetData(
                @"SELECT COUNT(*) AS Overdue 
                  FROM MaintenanceLog
                  WHERE NextDueDate < GETDATE()");
            if (maint.Rows.Count > 0)
                lblOverdueMaint.Text =
                    maint.Rows[0]["Overdue"].ToString();
        }

        private void LoadAlerts()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT BusID, ServiceType,
                    DATEDIFF(day, GETDATE(), NextDueDate) 
                        AS DaysUntilDue
                  FROM MaintenanceLog
                  WHERE DATEDIFF(day, GETDATE(), NextDueDate) <= 7
                  ORDER BY NextDueDate ASC");

            if (dt.Rows.Count == 0)
            {
                rptAlerts.Visible = false;
                lblNoAlerts.Visible = true;
            }
            else
            {
                rptAlerts.DataSource = dt;
                rptAlerts.DataBind();
                lblNoAlerts.Visible = false;
            }
        }

        // ── HELPER METHODS FOR ALERTS ─────────────────────
        protected string GetAlertClass(string days)
        {
            int d = int.Parse(days);
            if (d < 0) return "alert alert-red";
            if (d <= 4) return "alert alert-amber";
            return "alert alert-green";
        }

        protected string GetAlertIcon(string days)
        {
            int d = int.Parse(days);
            if (d < 0) return "🔴";
            if (d <= 4) return "🟡";
            return "✅";
        }

        protected string GetAlertText(string days)
        {
            int d = int.Parse(days);
            if (d < 0)
                return "OVERDUE by " + Math.Abs(d) + " days";
            if (d == 0)
                return "Due TODAY";
            return "Due in " + d + " days";
        }
    }
}