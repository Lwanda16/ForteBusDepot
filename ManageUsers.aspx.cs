using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace TechGurusGroup13
{
    public partial class ManageUsers
        : System.Web.UI.Page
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
                LoadUsers();
                LoadReports();
                LoadStats();
            }
        }

        private void LoadStats()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT
                    COUNT(*) AS Total,
                    SUM(CASE WHEN Role='driver'
                        THEN 1 ELSE 0 END) AS Drivers,
                    SUM(CASE WHEN Role='passenger'
                        THEN 1 ELSE 0 END) AS Passengers,
                    SUM(CASE WHEN IsActive=0
                        THEN 1 ELSE 0 END) AS Suspended
                  FROM Users
                  WHERE Role != 'admin'");

            if (dt.Rows.Count > 0)
            {
                lblTotal.Text =
                    dt.Rows[0]["Total"].ToString();
                lblDrivers.Text =
                    dt.Rows[0]["Drivers"].ToString();
                lblPassengers.Text =
                    dt.Rows[0]["Passengers"].ToString();
                lblSuspended.Text =
                    dt.Rows[0]["Suspended"].ToString();
            }
        }

        private void LoadUsers()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT UserID, FullName, Username,
                         Role, Phone, Email,
                         RegisteredOn, IsActive,
                         CASE WHEN IsActive=1
                              THEN 'Active'
                              ELSE 'Suspended'
                         END AS StatusLabel
                  FROM Users
                  WHERE Role != 'admin'
                  ORDER BY RegisteredOn DESC");

            gvUsers.DataSource = dt;
            gvUsers.DataBind();
        }

        private void LoadReports()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT ReportID, ReportedBy,
                         ReportedUser, ReportReason,
                         ISNULL(ReportDetails,'—')
                             AS ReportDetails,
                         ReportDate, Status
                  FROM Reports
                  ORDER BY ReportDate DESC");

            gvReports.DataSource = dt;
            gvReports.DataBind();
        }

        // ── USERS GRID ACTIONS ────────────────────────────
        protected void gvUsers_RowCommand(
            object sender, GridViewCommandEventArgs e)
        {
            string userID = e.CommandArgument.ToString();

            if (e.CommandName == "SuspendUser")
            {
                // Toggle between active and suspended
                DBHelper.Execute(
                    @"UPDATE Users
                      SET IsActive = CASE
                          WHEN IsActive = 1 THEN 0
                          ELSE 1 END
                      WHERE UserID = @ID",
                    new SqlParameter[]
                    {
                        new SqlParameter("@ID", userID)
                    });

                lblUserMsg.Text =
                    "✅ User status updated.";
            }
            else if (e.CommandName == "DeleteUser")
            {
                DBHelper.Execute(
                    @"DELETE FROM Users
                      WHERE UserID = @ID
                      AND   Role  != 'admin'",
                    new SqlParameter[]
                    {
                        new SqlParameter("@ID", userID)
                    });

                lblUserMsg.Text =
                    "✅ User deleted successfully.";
            }

            LoadUsers();
            LoadStats();
        }

        // ── REPORTS GRID ACTIONS ──────────────────────────
        protected void gvReports_RowCommand(
            object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Dismiss")
            {
                string reportID =
                    e.CommandArgument.ToString();

                DBHelper.Execute(
                    @"UPDATE Reports
                      SET Status = 'Reviewed'
                      WHERE ReportID = @ID",
                    new SqlParameter[]
                    {
                        new SqlParameter("@ID", reportID)
                    });

                lblReportMsg.Text =
                    "✅ Report marked as reviewed.";
                LoadReports();
            }
        }
    }
}