using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace TechGurusGroup13
{
    public partial class ReportUser
        : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }
        }

        protected void btnSubmitReport_Click(
            object sender, EventArgs e)
        {
            lblReportErr.Text = "";

            string reportedUser =
                txtReportedUser.Text.Trim();
            string reason = ddlReason.SelectedValue;
            string details = txtDetails.Text.Trim();
            string reporter =
                Session["Username"].ToString();

            // Validate
            if (reportedUser == "")
            {
                lblReportErr.Text =
                    "⚠️ Please enter the username of " +
                    "the person you are reporting.";
                return;
            }

            if (reportedUser.ToLower() ==
                reporter.ToLower())
            {
                lblReportErr.Text =
                    "⚠️ You cannot report yourself.";
                return;
            }

            if (reason == "")
            {
                lblReportErr.Text =
                    "⚠️ Please select a reason.";
                return;
            }

            // Check reported user exists
            DataTable dt = DBHelper.GetData(
                @"SELECT COUNT(*) AS Total FROM Users
                  WHERE Username = @User",
                new SqlParameter[]
                {
                    new SqlParameter("@User",
                        reportedUser)
                });

            if (int.Parse(dt.Rows[0]["Total"]
                .ToString()) == 0)
            {
                lblReportErr.Text =
                    "⚠️ No account found with that username.";
                return;
            }

            // Save report
            DBHelper.Execute(
                @"INSERT INTO Reports
                  (ReportedBy, ReportedUser,
                   ReportReason, ReportDetails)
                  VALUES
                  (@By, @User, @Reason, @Details)",
                new SqlParameter[]
                {
                    new SqlParameter("@By",      reporter),
                    new SqlParameter("@User",    reportedUser),
                    new SqlParameter("@Reason",  reason),
                    new SqlParameter("@Details",
                        details == "" ? (object)DBNull.Value
                        : details),
                });

            pnlForm.Visible = false;
            pnlDone.Visible = true;
        }
    }
}