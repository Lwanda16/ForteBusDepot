using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI.WebControls;

namespace TechGurusGroup13
{
    public partial class Reports : System.Web.UI.Page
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
                txtReportDate.Text = DateTime.Today.ToString("yyyy-MM-dd");
                BindDaily(DateTime.Today);

                gvFuelTrend.DataSource = GetFuelTrends();
                gvFuelTrend.DataBind();
                gvDriverPerf.DataSource = GetDriverPerformance();
                gvDriverPerf.DataBind();
                gvDueList.DataSource = GetDueList();
                gvDueList.DataBind();

                LoadMaintDetailModal();
                LoadFuelDetailModal();
            }
        }

        // ── 1. DAILY ROUTE COMPLETION SUMMARY ─────────────
        private DataTable GetDailyRoutes(DateTime day)
        {
            return DBHelper.GetData(
                @"SELECT RouteID AS [Route], RouteName AS [Route name],
                         ShiftsScheduled   AS [Shifts scheduled],
                         TripsCompleted    AS [Trips completed],
                         TripsInProgress   AS [Trips in progress],
                         PassengersCarried AS [Passengers carried],
                         TicketsSold       AS [Tickets sold],
                         TicketsBoarded    AS [Tickets boarded],
                         CASE WHEN ShiftsScheduled = 0 THEN 'Not scheduled'
                              WHEN TripsCompleted >= ShiftsScheduled THEN 'Completed'
                              WHEN TripsCompleted + TripsInProgress > 0 THEN 'In progress'
                              ELSE 'Not started' END AS [Completion status]
                  FROM (
                      SELECT r.RouteID, r.RouteName,
                        (SELECT COUNT(*) FROM Shift s
                          WHERE s.RouteID = r.RouteID
                            AND s.ShiftDate = @D) AS ShiftsScheduled,
                        (SELECT COUNT(*) FROM TripLog t
                          JOIN Shift s ON s.ShiftID = t.ShiftID
                          WHERE s.RouteID = r.RouteID
                            AND CAST(t.StartTime AS DATE) = @D
                            AND t.Status = 'Completed') AS TripsCompleted,
                        (SELECT COUNT(*) FROM TripLog t
                          JOIN Shift s ON s.ShiftID = t.ShiftID
                          WHERE s.RouteID = r.RouteID
                            AND CAST(t.StartTime AS DATE) = @D
                            AND t.Status = 'In Progress') AS TripsInProgress,
                        (SELECT ISNULL(SUM(t.PassengersBoarded),0) FROM TripLog t
                          JOIN Shift s ON s.ShiftID = t.ShiftID
                          WHERE s.RouteID = r.RouteID
                            AND CAST(t.StartTime AS DATE) = @D
                            AND t.Status = 'Completed') AS PassengersCarried,
                        (SELECT COUNT(*) FROM Ticket k
                          WHERE k.RouteID = r.RouteID
                            AND CAST(k.IssueDateTime AS DATE) = @D) AS TicketsSold,
                        (SELECT COUNT(*) FROM Ticket k
                          WHERE k.RouteID = r.RouteID AND k.IsUsed = 1
                            AND CAST(k.UsedOn AS DATE) = @D) AS TicketsBoarded
                      FROM Route r
                  ) x
                  ORDER BY RouteID",
                new SqlParameter[] { new SqlParameter("@D", day.Date) });
        }

        private void BindDaily(DateTime day)
        {
            gvDailyRoutes.DataSource = GetDailyRoutes(day);
            gvDailyRoutes.DataBind();
        }

        // ── 2. FUEL EFFICIENCY TRENDS ─────────────────────
        private DataTable GetFuelTrends()
        {
            return DBHelper.GetData(
                @"SELECT BusID AS [Bus],
                         FORMAT(FuelDate,'yyyy-MM') AS [Month],
                         COUNT(*) AS [Fill-ups],
                         CAST(SUM(LitresFilled) AS DECIMAL(10,1)) AS [Litres],
                         ISNULL(SUM(CASE WHEN Km > 0 THEN Km END),0) AS [Km travelled],
                         CAST(SUM(CASE WHEN Km > 0 THEN Km END)
                              / NULLIF(SUM(CASE WHEN Km > 0
                                    THEN LitresFilled END),0)
                              AS DECIMAL(6,2)) AS [Km per litre],
                         CAST(SUM(LitresFilled * CostPerLitre)
                              AS DECIMAL(10,2)) AS [Fuel cost (R)]
                  FROM (
                      SELECT FuelLogID, BusID, FuelDate, LitresFilled, CostPerLitre,
                             OdometerReading - LAG(OdometerReading) OVER
                                 (PARTITION BY BusID
                                  ORDER BY FuelDate, FuelLogID) AS Km
                      FROM FuelLog
                  ) f
                  GROUP BY BusID, FORMAT(FuelDate,'yyyy-MM')
                  ORDER BY [Month] DESC, [Bus]");
        }

        // ── 3. DRIVER PERFORMANCE ─────────────────────────
        private DataTable GetDriverPerformance()
        {
            return DBHelper.GetData(
                @"SELECT d.DriverID AS [Driver ID], d.FullName AS [Name],
                         d.Status AS [Status],
                         (SELECT COUNT(*) FROM Shift s
                           WHERE s.DriverID = d.DriverID) AS [Shifts assigned],
                         (SELECT COUNT(*) FROM TripLog t
                           JOIN Shift s ON s.ShiftID = t.ShiftID
                           WHERE s.DriverID = d.DriverID
                             AND t.Status = 'Completed') AS [Trips completed],
                         (SELECT ISNULL(SUM(t.PassengersBoarded),0) FROM TripLog t
                           JOIN Shift s ON s.ShiftID = t.ShiftID
                           WHERE s.DriverID = d.DriverID
                             AND t.Status = 'Completed') AS [Passengers carried],
                         (SELECT COUNT(*) FROM Ticket k
                           WHERE k.UsedByDriver = d.FullName) AS [Tickets verified],
                         (SELECT COUNT(*) FROM MaintenanceIssues i
                           WHERE i.ReportedBy = d.FullName) AS [Faults reported]
                  FROM Driver d
                  ORDER BY [Trips completed] DESC, d.DriverID");
        }

        // ── 4. MAINTENANCE DUE / OVERDUE ──────────────────
        private DataTable GetDueList()
        {
            return DBHelper.GetData(
                @"SELECT b.BusID AS [Bus], b.Status AS [Bus status],
                         ISNULL(m.ServiceType,'-') AS [Last service],
                         ISNULL(FORMAT(m.DatePerformed,'dd MMM yyyy'),'-')
                             AS [Serviced on],
                         ISNULL(FORMAT(m.NextDueDate,'dd MMM yyyy'),'-')
                             AS [Next due],
                         CASE WHEN m.NextDueDate IS NULL THEN '-'
                              ELSE CAST(DATEDIFF(day, GETDATE(), m.NextDueDate)
                                        AS VARCHAR(10)) END AS [Days until due],
                         CASE WHEN m.NextDueDate IS NULL THEN 'No service record'
                              WHEN m.NextDueDate < GETDATE() THEN 'Overdue'
                              WHEN DATEDIFF(day, GETDATE(), m.NextDueDate) <= 7
                                   THEN 'Due soon'
                              ELSE 'OK' END AS [Priority]
                  FROM Bus b
                  LEFT JOIN (
                      SELECT l.BusID, l.ServiceType, l.DatePerformed, l.NextDueDate
                      FROM MaintenanceLog l
                      JOIN (SELECT BusID, MAX(DatePerformed) AS LastDate
                            FROM MaintenanceLog GROUP BY BusID) x
                        ON x.BusID = l.BusID AND x.LastDate = l.DatePerformed
                  ) m ON m.BusID = b.BusID
                  ORDER BY CASE WHEN m.NextDueDate IS NULL THEN 1 ELSE 0 END,
                           m.NextDueDate");
        }

        protected void gvDueList_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.DataRow) return;
            TableCell c = e.Row.Cells[e.Row.Cells.Count - 1];
            c.Font.Bold = true;
            if (c.Text == "Overdue")
                c.ForeColor = System.Drawing.Color.FromArgb(139, 32, 32);
            else if (c.Text == "Due soon")
                c.ForeColor = System.Drawing.Color.FromArgb(122, 80, 0);
            else if (c.Text == "OK")
                c.ForeColor = System.Drawing.Color.FromArgb(28, 61, 30);
        }

        // ── BUTTONS ───────────────────────────────────────
        protected void btnShowDate_Click(object sender, EventArgs e)
        {
            DateTime d;
            if (!DateTime.TryParse(txtReportDate.Text.Trim(), out d))
            {
                lblExportMsg.Text = "⚠️ Enter a valid date (YYYY-MM-DD).";
                return;
            }
            lblExportMsg.Text = "";
            BindDaily(d);
        }

        private DateTime ChosenDate()
        {
            DateTime d;
            return DateTime.TryParse(txtReportDate.Text.Trim(), out d)
                ? d : DateTime.Today;
        }

        protected void btnExport1_Click(object sender, EventArgs e)
        {
            DateTime d = ChosenDate();
            ExportToCSV(GetDailyRoutes(d),
                "Daily_Route_Completion_" + d.ToString("yyyyMMdd"));
        }
        protected void btnExport2_Click(object sender, EventArgs e)
        { ExportToCSV(GetFuelTrends(), "Fuel_Efficiency_Trends"); }
        protected void btnExport3_Click(object sender, EventArgs e)
        { ExportToCSV(GetDriverPerformance(), "Driver_Performance_Report"); }
        protected void btnExport4_Click(object sender, EventArgs e)
        { ExportToCSV(GetDueList(), "Maintenance_Due_Overdue_List"); }

        // ── DETAIL MODALS (unchanged) ─────────────────────
        private void LoadMaintDetailModal()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT BusID, ServiceType, DatePerformed, NextDueDate,
                         MechanicName, Cost,
                         CASE WHEN NextDueDate < GETDATE() THEN 'Overdue'
                              WHEN DATEDIFF(day, GETDATE(), NextDueDate) <= 7
                                   THEN 'Due Soon'
                              ELSE 'OK' END AS Priority
                  FROM MaintenanceLog
                  ORDER BY DatePerformed DESC");

            gvMaintDetail.DataSource = dt;
            gvMaintDetail.DataBind();

            decimal total = 0;
            var buses = new System.Collections.Generic.HashSet<string>();
            foreach (DataRow r in dt.Rows)
            {
                total += Convert.ToDecimal(r["Cost"]);
                buses.Add(r["BusID"].ToString());
            }
            lblMTotalServices.Text = dt.Rows.Count.ToString();
            lblMTotalCost.Text = total.ToString("N2");
            lblMBusesServiced.Text = buses.Count.ToString();
            lblMAvgCost.Text = dt.Rows.Count > 0
                ? (total / dt.Rows.Count).ToString("N2") : "0.00";
        }

        private void LoadFuelDetailModal()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT BusID, FuelDate, LitresFilled, CostPerLitre,
                         LitresFilled * CostPerLitre AS TotalCost,
                         OdometerReading, StationName
                  FROM FuelLog ORDER BY FuelDate DESC");

            gvFuelDetail.DataSource = dt;
            gvFuelDetail.DataBind();

            decimal litres = 0, cost = 0;
            foreach (DataRow r in dt.Rows)
            {
                litres += Convert.ToDecimal(r["LitresFilled"]);
                cost += Convert.ToDecimal(r["TotalCost"]);
            }
            lblFTotalFillUps.Text = dt.Rows.Count.ToString();
            lblFTotalLitres.Text = litres.ToString("N1");
            lblFFuelCost.Text = cost.ToString("N2");
            lblFAvgCost.Text = litres > 0
                ? (cost / litres).ToString("N2") : "0.00";
        }

        // ── SHARED CSV EXPORT ─────────────────────────────
        private void ExportToCSV(DataTable dt, string fileName)
        {
            if (dt == null || dt.Rows.Count == 0)
            {
                lblExportMsg.Text = "⚠️ No data to export yet.";
                return;
            }

            StringBuilder sb = new StringBuilder();
            sb.AppendLine("Forte Bus Depot & Transit Management System");
            sb.AppendLine("Report: " + fileName.Replace("_", " "));
            sb.AppendLine("Generated: " +
                DateTime.Now.ToString("dd MMMM yyyy HH:mm"));
            sb.AppendLine("Generated By: " +
                (Session["Username"] != null
                    ? Session["Username"].ToString() : "System Administrator"));
            sb.AppendLine("");

            for (int i = 0; i < dt.Columns.Count; i++)
            {
                sb.Append("\"" + dt.Columns[i].ColumnName + "\"");
                if (i < dt.Columns.Count - 1) sb.Append(",");
            }
            sb.AppendLine("");

            foreach (DataRow row in dt.Rows)
            {
                for (int i = 0; i < dt.Columns.Count; i++)
                {
                    string v = row[i] == DBNull.Value ? ""
                        : row[i].ToString().Replace("\"", "\"\"");
                    sb.Append("\"" + v + "\"");
                    if (i < dt.Columns.Count - 1) sb.Append(",");
                }
                sb.AppendLine("");
            }

            Response.Clear();
            Response.ContentType = "text/csv";
            Response.AddHeader("Content-Disposition",
                "attachment; filename=\"" + fileName + "_" +
                DateTime.Now.ToString("yyyyMMdd_HHmm") + ".csv\"");
            Response.Write(sb.ToString());
            Response.End();
        }
    }
}