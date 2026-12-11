using System;
using System.Data;
using System.Web.UI;

namespace TechGurusGroup13
{
    public partial class Dashboard : System.Web.UI.Page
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

            lblWelcome.Text =
                Session["Username"].ToString();
            lblDate.Text =
                DateTime.Now.ToString(
                    "dddd, dd MMMM yyyy");

            LoadStats();
            LoadAlerts();
            LoadAnalytics();
        }

        // ── LOAD STATS ────────────────────────────────────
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

            // Passenger count
            DataTable passengers = DBHelper.GetData(
                @"SELECT COUNT(*) AS Total
                  FROM Users
                  WHERE Role     = 'passenger'
                  AND   IsActive = 1");
            if (passengers.Rows.Count > 0)
            {
                lblTotalPassengers.Text =
                    passengers.Rows[0]["Total"]
                        .ToString();
                lblSumPassengers.Text =
                    passengers.Rows[0]["Total"]
                        .ToString();
            }

            // ── OVERDUE — most recent service per bus ─────
            DataTable maint = DBHelper.GetData(
                @"SELECT COUNT(*) AS Overdue
                  FROM (
                      SELECT BusID,
                             MAX(NextDueDate)
                                 AS LastDueDate
                      FROM MaintenanceLog
                      GROUP BY BusID
                  ) AS Latest
                  WHERE LastDueDate < GETDATE()");

            if (maint.Rows.Count > 0)
                lblOverdueMaint.Text =
                    maint.Rows[0]["Overdue"].ToString();
        }

        // ── LOAD ALERTS ───────────────────────────────────
        // Only shows the most recent service record
        // per bus — so once a new service is logged
        // with a future NextDueDate the alert clears
        private void LoadAlerts()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT m.BusID,
                         m.ServiceType,
                         m.NextDueDate,
                         DATEDIFF(day, GETDATE(),
                             m.NextDueDate)
                             AS DaysUntilDue
                  FROM MaintenanceLog m
                  INNER JOIN (
                      SELECT BusID,
                             MAX(DatePerformed)
                                 AS LastService
                      FROM MaintenanceLog
                      GROUP BY BusID
                  ) Latest
                    ON m.BusID = Latest.BusID
                    AND m.DatePerformed =
                        Latest.LastService
                  WHERE m.NextDueDate <=
                        DATEADD(day, 7, GETDATE())
                  ORDER BY m.NextDueDate ASC");

            if (dt.Rows.Count == 0)
            {
                rptAlerts.Visible = false;
                lblNoAlerts.Visible = true;
            }
            else
            {
                rptAlerts.DataSource = dt;
                rptAlerts.DataBind();
                rptAlerts.Visible = true;
                lblNoAlerts.Visible = false;
            }
        }

        // ── ALERT HELPER METHODS ──────────────────────────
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
                return "OVERDUE by " +
                    Math.Abs(d) + " days";
            if (d == 0)
                return "Due TODAY";
            return "Due in " + d + " days";
        }

        // ── LOAD ANALYTICS ────────────────────────────────
        private void LoadAnalytics()
        {
            // Ticket sales and revenue
            DataTable sales = DBHelper.GetData(
                @"SELECT
                    COUNT(*) AS TotalTickets,
                    ISNULL(SUM(Fare),0)
                        AS TotalRevenue,
                    SUM(CASE
                        WHEN MONTH(IssueDateTime)
                           = MONTH(GETDATE())
                        AND YEAR(IssueDateTime)
                           = YEAR(GETDATE())
                        THEN 1 ELSE 0 END)
                        AS MonthTickets,
                    ISNULL(SUM(CASE
                        WHEN MONTH(IssueDateTime)
                           = MONTH(GETDATE())
                        AND YEAR(IssueDateTime)
                           = YEAR(GETDATE())
                        THEN Fare ELSE 0 END),0)
                        AS MonthRevenue
                  FROM Ticket");

            if (sales.Rows.Count > 0)
            {
                lblTotalTickets.Text =
                    sales.Rows[0]["TotalTickets"]
                        .ToString();
                lblTotalRevenue.Text =
                    Convert.ToDecimal(
                        sales.Rows[0]["TotalRevenue"])
                        .ToString("N2");
                lblMonthTickets.Text =
                    sales.Rows[0]["MonthTickets"]
                        .ToString();
                lblMonthRevenue.Text =
                    Convert.ToDecimal(
                        sales.Rows[0]["MonthRevenue"])
                        .ToString("N2");
            }

            // Top 5 most booked routes
            DataTable routes = DBHelper.GetData(
                @"SELECT TOP 5
                      RouteID,
                      COUNT(*) AS TotalBookings,
                      ISNULL(SUM(Fare),0)
                          AS TotalRevenue
                  FROM Ticket
                  GROUP BY RouteID
                  ORDER BY TotalBookings DESC");

            gvTopRoutes.DataSource = routes;
            gvTopRoutes.DataBind();

            // Fuel costs
            DataTable fuel = DBHelper.GetData(
                @"SELECT
                    ISNULL(SUM(LitresFilled
                        * CostPerLitre),0)
                        AS TotalFuel,
                    ISNULL(SUM(CASE
                        WHEN MONTH(FuelDate)
                           = MONTH(GETDATE())
                        AND YEAR(FuelDate)
                           = YEAR(GETDATE())
                        THEN LitresFilled
                             * CostPerLitre
                        ELSE 0 END),0)
                        AS MonthFuel
                  FROM FuelLog");

            if (fuel.Rows.Count > 0)
            {
                lblTotalFuel.Text =
                    Convert.ToDecimal(
                        fuel.Rows[0]["TotalFuel"])
                        .ToString("N2");
                lblMonthFuel.Text =
                    Convert.ToDecimal(
                        fuel.Rows[0]["MonthFuel"])
                        .ToString("N2");
            }

            // Fuel by bus — top 5
            DataTable fuelBus = DBHelper.GetData(
                @"SELECT TOP 5
                      BusID,
                      COUNT(*) AS FillUps,
                      ISNULL(SUM(LitresFilled),0)
                          AS TotalLitres,
                      ISNULL(SUM(LitresFilled
                          * CostPerLitre),0)
                          AS TotalCost
                  FROM FuelLog
                  GROUP BY BusID
                  ORDER BY TotalCost DESC");

            gvFuelByBus.DataSource = fuelBus;
            gvFuelByBus.DataBind();

            // Maintenance costs
            DataTable maintCost = DBHelper.GetData(
                @"SELECT
                    ISNULL(SUM(Cost),0)
                        AS TotalMaint,
                    ISNULL(SUM(CASE
                        WHEN MONTH(DatePerformed)
                           = MONTH(GETDATE())
                        AND YEAR(DatePerformed)
                           = YEAR(GETDATE())
                        THEN Cost ELSE 0 END),0)
                        AS MonthMaint
                  FROM MaintenanceLog");

            if (maintCost.Rows.Count > 0)
            {
                lblTotalMaint.Text =
                    Convert.ToDecimal(
                        maintCost.Rows[0]["TotalMaint"])
                        .ToString("N2");
                lblMonthMaint.Text =
                    Convert.ToDecimal(
                        maintCost.Rows[0]["MonthMaint"])
                        .ToString("N2");
            }
        }
    }
}