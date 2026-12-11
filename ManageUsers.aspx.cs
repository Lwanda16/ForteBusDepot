using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace TechGurusGroup13
{
    public partial class ManageUsers
        : System.Web.UI.Page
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
                LoadUsers();
                LoadReports();
                LoadStats();

                if (Request.QueryString["reviewed"] == "1")
                    lblReportMsg.Text = "✅ Report marked as reviewed and removed from the list.";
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

        private void LoadUsers(
            string search = "",
            string role = "",
            string status = "")
        {
            string query =
                @"SELECT UserID, FullName, Username,
                         Role, Phone, Email,
                         RegisteredOn, IsActive,
                         CASE WHEN IsActive = 1
                              THEN 'Active'
                              ELSE 'Suspended'
                         END AS StatusLabel,
                         (SELECT COUNT(*)
                          FROM Reports r
                          WHERE r.ReportedUser = Users.Username)
                              AS ReportCount
                  FROM Users
                  WHERE Role != 'admin'";

            var conditions =
                new List<string>();
            var parameters =
                new List<SqlParameter>();

            if (search != "")
            {
                conditions.Add(
                    @"(FullName  LIKE @Search
                    OR Username  LIKE @Search
                    OR Email     LIKE @Search
                    OR Phone     LIKE @Search)");
                parameters.Add(new SqlParameter(
                    "@Search", "%" + search + "%"));
            }

            if (role != "")
            {
                conditions.Add("Role = @Role");
                parameters.Add(new SqlParameter(
                    "@Role", role));
            }

            if (status != "")
            {
                conditions.Add(
                    "IsActive = @Status");
                parameters.Add(new SqlParameter(
                    "@Status", status));
            }

            if (conditions.Count > 0)
                query += " AND " +
                    string.Join(" AND ",
                        conditions.ToArray());

            query +=
                " ORDER BY RegisteredOn DESC";

            DataTable dt = parameters.Count > 0
                ? DBHelper.GetData(query,
                    parameters.ToArray())
                : DBHelper.GetData(query);

            gvUsers.DataSource = dt;
            gvUsers.DataBind();
        }

        private void LoadReports()
        {
            try
            {
                DataTable dt = DBHelper.GetData(
                    @"SELECT r.ReportID, r.ReportedBy, r.ReportedUser,
                     r.ReportReason,
                     ISNULL(r.ReportDetails,'—') AS ReportDetails,
                     r.ReportDate, r.Status,
                     (SELECT COUNT(*) FROM Reports x
                      WHERE x.ReportedUser = r.ReportedUser) AS TimesReported
              FROM Reports r
              WHERE r.Status = 'Pending'
              ORDER BY r.ReportDate DESC");

                gvReports.DataSource = dt;
                gvReports.DataBind();
            }
            catch (Exception ex)
            {
                lblReportMsg.Text = "⚠️ Could not load reports: " + ex.Message;
            }
        }

        // ── SEARCH ────────────────────────────────────
        protected void btnSearchUsers_Click(
            object sender, EventArgs e)
        {
            LoadUsers(
                txtSearch.Text.Trim(),
                ddlRoleFilter.SelectedValue,
                ddlStatusFilter.SelectedValue);

            lblSearchResult.Text =
                "Search results updated.";
        }

        protected void btnClearSearch_Click(
            object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlRoleFilter.SelectedIndex = 0;
            ddlStatusFilter.SelectedIndex = 0;
            lblSearchResult.Text = "";
            LoadUsers();
        }

        // ── USERS GRID ACTIONS ────────────────────────
        protected void gvUsers_RowCommand(
            object sender,
            GridViewCommandEventArgs e)
        {
            string userID =
                e.CommandArgument.ToString();

            if (e.CommandName == "SuspendUser")
            {
                DBHelper.Execute(
                    @"UPDATE Users
                      SET IsActive = CASE
                          WHEN IsActive = 1
                          THEN 0 ELSE 1 END
                      WHERE UserID = @ID",
                    new SqlParameter[]
                    {
                        new SqlParameter(
                            "@ID", userID)
                    });

                lblUserMsg.Text =
                    "✅ User status updated.";
            }
            else if (e.CommandName == "DeleteUser")
            {
                DataTable userInfo = DBHelper.GetData(
                    @"SELECT FullName, Role, Username
                      FROM Users
                      WHERE UserID = @ID
                      AND   Role  != 'admin'",
                    new SqlParameter[]
                    {
                        new SqlParameter(
                            "@ID", userID)
                    });

                if (userInfo.Rows.Count == 0)
                {
                    lblUserMsg.Text =
                        "⚠️ User not found.";
                    LoadUsers();
                    LoadStats();
                    return;
                }

                string role =
                    userInfo.Rows[0]["Role"]
                        .ToString();
                string fullName =
                    userInfo.Rows[0]["FullName"]
                        .ToString();
                string username =
                    userInfo.Rows[0]["Username"]
                        .ToString();

                try
                {
                    if (role == "driver")
                    {
                        DBHelper.Execute(
                            @"DELETE FROM Shift
                              WHERE DriverID IN (
                                  SELECT DriverID
                                  FROM Driver
                                  WHERE FullName = @Name)",
                            new SqlParameter[]
                            {
                                new SqlParameter(
                                    "@Name", fullName)
                            });

                        DBHelper.Execute(
                            @"DELETE FROM Driver
                              WHERE FullName = @Name",
                            new SqlParameter[]
                            {
                                new SqlParameter(
                                    "@Name", fullName)
                            });
                    }

                    if (role == "passenger")
                    {
                        DBHelper.Execute(
                            @"DELETE FROM Ticket
                              WHERE PassengerName
                                = @Name",
                            new SqlParameter[]
                            {
                                new SqlParameter(
                                    "@Name", fullName)
                            });
                    }

                    DBHelper.Execute(
                        @"DELETE FROM Reports
                          WHERE ReportedBy = @User
                             OR ReportedUser = @User",
                        new SqlParameter[]
                        {
                            new SqlParameter(
                                "@User", username)
                        });

                    DBHelper.Execute(
                        @"DELETE FROM Users
                          WHERE UserID = @ID
                          AND   Role  != 'admin'",
                        new SqlParameter[]
                        {
                            new SqlParameter(
                                "@ID", userID)
                        });

                    lblUserMsg.Text =
                        "✅ " + fullName +
                        " deleted from all tables.";
                }
                catch (Exception ex)
                {
                    lblUserMsg.Text =
                        "⚠️ Error: " + ex.Message;
                }
            }

            LoadUsers();
            LoadStats();
        }

        // ── REPORTS GRID ACTIONS ──────────────────────
        protected void gvReports_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Dismiss")
            {
                DBHelper.Execute(
                    @"UPDATE Reports SET Status = 'Reviewed' WHERE ReportID = @ID",
                    new SqlParameter[] {
                new SqlParameter("@ID", e.CommandArgument.ToString()) });

                // Reload so the report leaves the list and the bell dot updates
                Response.Redirect("~/ManageUsers.aspx?reviewed=1");
            }
        }
    }
}