using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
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
                LoadAllReports();
            }
        }

        private void LoadAllReports()
        {
            LoadRouteReport();
            LoadFuelReport();
            LoadDriverReport();
            LoadMaintenanceReport();
        }

        // ── REPORT 1: ROUTE SUMMARY ───────────────────────
        private void LoadRouteReport()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT
                    COUNT(*) AS Total,
                    SUM(CASE WHEN Status='Active' 
                        THEN 1 ELSE 0 END) AS Active,
                    SUM(CASE WHEN Status != 'Active' 
                        THEN 1 ELSE 0 END) AS Inactive,
                    SUM(CASE WHEN BusID IS NOT NULL 
                        THEN 1 ELSE 0 END) AS WithBus,
                    SUM(CASE WHEN BusID IS NULL 
                        THEN 1 ELSE 0 END) AS NoBus
                  FROM Route");

            if (dt.Rows.Count > 0)
            {
                lblTotalRoutes.Text =
                    dt.Rows[0]["Total"].ToString();
                lblActiveRoutes.Text =
                    dt.Rows[0]["Active"].ToString();
                lblInactiveRoutes.Text =
                    dt.Rows[0]["Inactive"].ToString();
                lblRoutesWithBus.Text =
                    dt.Rows[0]["WithBus"].ToString();
                lblRoutesNoBus.Text =
                    dt.Rows[0]["NoBus"].ToString();
            }
        }

        // ── REPORT 2: FUEL EFFICIENCY ─────────────────────
        private void LoadFuelReport()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT
                    COUNT(*)             AS Records,
                    ISNULL(SUM(LitresFilled), 0) AS TotalL,
                    ISNULL(SUM(LitresFilled * CostPerLitre), 0) 
                        AS TotalCost,
                    ISNULL(AVG(CostPerLitre), 0) AS AvgCost
                  FROM FuelLog");

            if (dt.Rows.Count > 0)
            {
                lblFuelRecords.Text =
                    dt.Rows[0]["Records"].ToString();
                lblTotalLitres.Text =
                    dt.Rows[0]["TotalL"].ToString() + " L";
                lblTotalFuelCost.Text = "R" +
                    string.Format("{0:N2}",
                        dt.Rows[0]["TotalCost"]);
                lblAvgCost.Text = "R" +
                    string.Format("{0:N2}",
                        dt.Rows[0]["AvgCost"]);
            }

            // Load fuel detail table
            DataTable fuel = DBHelper.GetData(
                @"SELECT BusID, FuelDate, LitresFilled,
                         CostPerLitre,
                         LitresFilled * CostPerLitre AS TotalCost,
                         StationName
                  FROM FuelLog
                  ORDER BY FuelDate DESC");

            gvFuelReport.DataSource = fuel;
            gvFuelReport.DataBind();
        }

        // ── REPORT 3: DRIVER PERFORMANCE ──────────────────
        private void LoadDriverReport()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT
                    COUNT(*) AS Total,
                    SUM(CASE WHEN Status='On Duty' 
                        THEN 1 ELSE 0 END) AS OnDuty,
                    SUM(CASE WHEN Status='Off Duty' 
                        THEN 1 ELSE 0 END) AS OffDuty,
                    SUM(CASE WHEN Status='On Leave' 
                        THEN 1 ELSE 0 END) AS OnLeave
                  FROM Driver");

            if (dt.Rows.Count > 0)
            {
                lblTotalDrivers.Text =
                    dt.Rows[0]["Total"].ToString();
                lblOnDuty.Text =
                    dt.Rows[0]["OnDuty"].ToString();
                lblOffDuty.Text =
                    dt.Rows[0]["OffDuty"].ToString();
                lblOnLeave.Text =
                    dt.Rows[0]["OnLeave"].ToString();
            }

            DataTable shifts = DBHelper.GetData(
                "SELECT COUNT(*) AS Total FROM Shift");
            if (shifts.Rows.Count > 0)
                lblTotalShifts.Text =
                    shifts.Rows[0]["Total"].ToString();
        }

        // ── REPORT 4: MAINTENANCE DUE LIST ────────────────
        private void LoadMaintenanceReport()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT
                    COUNT(*) AS Total,
                    SUM(CASE WHEN NextDueDate < GETDATE() 
                        THEN 1 ELSE 0 END) AS Overdue,
                    SUM(CASE WHEN DATEDIFF(day,GETDATE(),
                        NextDueDate) BETWEEN 0 AND 7 
                        THEN 1 ELSE 0 END) AS DueSoon,
                    ISNULL(SUM(Cost), 0) AS TotalCost
                  FROM MaintenanceLog");

            if (dt.Rows.Count > 0)
            {
                lblTotalRecords.Text =
                    dt.Rows[0]["Total"].ToString();
                lblOverdueCount.Text =
                    dt.Rows[0]["Overdue"].ToString();
                lblDueSoon.Text =
                    dt.Rows[0]["DueSoon"].ToString();
                lblTotalMaintCost.Text = "R" +
                    string.Format("{0:N2}",
                        dt.Rows[0]["TotalCost"]);
            }

            // Load maintenance detail table
            DataTable maint = DBHelper.GetData(
                @"SELECT BusID, ServiceType,
                         DatePerformed, NextDueDate,
                         DATEDIFF(day, GETDATE(), NextDueDate) 
                             AS DaysUntilDue,
                         MechanicName, Cost
                  FROM MaintenanceLog
                  ORDER BY NextDueDate ASC");

            gvMaintReport.DataSource = maint;
            gvMaintReport.DataBind();
        }

        // ── EXPORT 1: ROUTE SUMMARY ───────────────────────────────
        protected void btnExport1_Click(object sender, EventArgs e)
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT RouteID, RouteName, StartPoint,
                 EndPoint, TotalStops, Distance,
                 Frequency, Status,
                 ISNULL(BusID, 'Not Assigned') AS BusID
          FROM Route
          ORDER BY RouteID");

            ExportToCSV(dt, "Route_Summary_Report");
        }

        // ── EXPORT 2: FUEL EFFICIENCY ─────────────────────────────
        protected void btnExport2_Click(object sender, EventArgs e)
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT BusID,
                 FORMAT(FuelDate,'dd MMM yyyy') AS FuelDate,
                 LitresFilled,
                 CostPerLitre,
                 CAST(LitresFilled * CostPerLitre
                      AS DECIMAL(8,2)) AS TotalCost,
                 OdometerReading,
                 StationName
          FROM FuelLog
          ORDER BY FuelDate DESC");

            ExportToCSV(dt, "Fuel_Efficiency_Report");
        }

        // ── EXPORT 3: DRIVER REPORT ───────────────────────────────
        protected void btnExport3_Click(object sender, EventArgs e)
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT d.DriverID, d.FullName,
                 d.LicenceCode, d.Phone,
                 d.Status,
                 FORMAT(d.LicenceExpiry,'dd MMM yyyy')
                     AS LicenceExpiry,
                 COUNT(s.ShiftID) AS TotalShifts
          FROM Driver d
          LEFT JOIN Shift s ON d.DriverID = s.DriverID
          GROUP BY d.DriverID, d.FullName,
                   d.LicenceCode, d.Phone,
                   d.Status, d.LicenceExpiry
          ORDER BY d.DriverID");

            ExportToCSV(dt, "Driver_Performance_Report");
        }

        // ── EXPORT 4: MAINTENANCE DUE LIST ───────────────────────
        protected void btnExport4_Click(object sender, EventArgs e)
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT m.BusID, m.ServiceType,
                 FORMAT(m.DatePerformed,'dd MMM yyyy')
                     AS DatePerformed,
                 FORMAT(m.NextDueDate,'dd MMM yyyy')
                     AS NextDueDate,
                 DATEDIFF(day, GETDATE(), m.NextDueDate)
                     AS DaysUntilDue,
                 m.MechanicName,
                 m.Cost,
                 CASE
                     WHEN m.NextDueDate < GETDATE()
                          THEN 'OVERDUE'
                     WHEN DATEDIFF(day,GETDATE(),
                          m.NextDueDate) <= 7
                          THEN 'DUE SOON'
                     ELSE 'OK'
                 END AS Priority
          FROM MaintenanceLog m
          ORDER BY m.NextDueDate ASC");

            ExportToCSV(dt, "Maintenance_Due_Report");
        }

        // ── SHARED CSV EXPORT METHOD ──────────────────────────────
        private void ExportToCSV(DataTable dt, string fileName)
        {
            if (dt == null || dt.Rows.Count == 0)
            {
                // No data — show message instead of empty file
                lblR1Export.Text =
                    "⚠️ No data available to export yet. " +
                    "Add data to the system first.";
                lblR2Export.Text = lblR1Export.Text;
                lblR3Export.Text = lblR1Export.Text;
                lblR4Export.Text = lblR1Export.Text;
                return;
            }

            System.Text.StringBuilder sb =
                new System.Text.StringBuilder();

            // ── HEADER ROW ────────────────────────────────────────
            sb.AppendLine(
                "Forte Bus Depot & Transit Management System");
            sb.AppendLine(
                "Report: " + fileName.Replace("_", " "));
            sb.AppendLine(
                "Generated: " +
                DateTime.Now.ToString("dd MMMM yyyy HH:mm"));
            sb.AppendLine(
                "Generated By: " +
                (Session["Username"] != null
                    ? Session["Username"].ToString()
                    : "System Administrator"));
            sb.AppendLine("");

            // ── COLUMN HEADERS ────────────────────────────────────
            for (int i = 0; i < dt.Columns.Count; i++)
            {
                sb.Append("\"" +
                    dt.Columns[i].ColumnName + "\"");
                if (i < dt.Columns.Count - 1)
                    sb.Append(",");
            }
            sb.AppendLine("");

            // ── DATA ROWS ─────────────────────────────────────────
            foreach (System.Data.DataRow row in dt.Rows)
            {
                for (int i = 0; i < dt.Columns.Count; i++)
                {
                    string value = row[i] == DBNull.Value
                        ? ""
                        : row[i].ToString()
                            .Replace("\"", "\"\"");
                    sb.Append("\"" + value + "\"");
                    if (i < dt.Columns.Count - 1)
                        sb.Append(",");
                }
                sb.AppendLine("");
            }

            // ── SEND TO BROWSER AS FILE DOWNLOAD ──────────────────
            string fullFileName = fileName + "_" +
                DateTime.Now.ToString("yyyyMMdd_HHmm") + ".csv";

            Response.Clear();
            Response.ContentType = "text/csv";
            Response.AddHeader(
                "Content-Disposition",
                "attachment; filename=\"" + fullFileName + "\"");
            Response.Write(sb.ToString());
            Response.End();
        }
    }
}