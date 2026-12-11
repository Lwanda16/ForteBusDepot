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
    public partial class ManageMaintenance : System.Web.UI.Page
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
                LoadMaintTable();
                LoadBusDropdowns();
                LoadStatCards();
                LoadIssuesTable();
                LoadAlertRoutes();
                LoadAlertsTable();
            }
        }

        private void LoadAlertRoutes()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT RouteID,
                 RouteID + ' — ' + RouteName
                     AS DisplayName
          FROM Route
          ORDER BY RouteID");

            ddlAlertRoute.DataSource = dt;
            ddlAlertRoute.DataTextField = "DisplayName";
            ddlAlertRoute.DataValueField = "RouteID";
            ddlAlertRoute.DataBind();
            ddlAlertRoute.Items.Insert(
                0, new System.Web.UI.WebControls
                    .ListItem("All Routes", ""));
        }

        private void LoadAlertsTable()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT AlertID,
                 ISNULL(RouteID,'All Routes')
                     AS RouteID,
                 AlertType, AlertMessage,
                 PostedBy, PostedOn
          FROM ServiceAlerts
          WHERE IsActive = 1
          ORDER BY PostedOn DESC");

            gvAlerts.DataSource = dt;
            gvAlerts.DataBind();
        }

        protected void btnPostAlert_Click(
            object sender, EventArgs e)
        {
            lblAlertMsg.Text = "";

            if (txtAlertMessage.Text.Trim() == "")
            {
                lblAlertMsg.Text =
                    "⚠️ Please enter an alert message.";
                return;
            }

            try
            {
                string routeID =
                    ddlAlertRoute.SelectedValue == ""
                    ? null
                    : ddlAlertRoute.SelectedValue;

                DBHelper.Execute(
                    @"INSERT INTO ServiceAlerts
              (RouteID, AlertType,
               AlertMessage, PostedBy)
              VALUES
              (@RouteID, @Type,
               @Message, @By)",
                    new SqlParameter[]
                    {
                new SqlParameter("@RouteID",
                    (object)routeID ?? DBNull.Value),
                new SqlParameter("@Type",
                    ddlAlertType.SelectedValue),
                new SqlParameter("@Message",
                    txtAlertMessage.Text.Trim()),
                new SqlParameter("@By",
                    Session["Username"].ToString()),
                    });

                lblAlertMsg.Text =
                    "✅ Alert posted successfully. " +
                    "Passengers can see it now.";

                txtAlertMessage.Text = "";
                LoadAlertsTable();
            }
            catch (Exception ex)
            {
                lblAlertMsg.Text =
                    "⚠️ Error: " + ex.Message;
            }
        }

        protected void gvAlerts_RowCommand(
            object sender,
            GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ClearAlert")
            {
                DBHelper.Execute(
                    @"UPDATE ServiceAlerts
              SET IsActive = 0
              WHERE AlertID = @ID",
                    new SqlParameter[]
                    {
                new SqlParameter("@ID",
                    e.CommandArgument.ToString())
                    });

                lblAlertMsg.Text =
                    "✅ Alert cleared.";
                LoadAlertsTable();
            }
        }

        private void LoadIssuesTable()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT IssueID, BusID, IssueType,
                 Priority, ReportedBy,
                 DateReported, Status,
                 ISNULL(Notes, '—') AS Notes
          FROM MaintenanceIssues
          ORDER BY DateReported DESC");

            gvIssues.DataSource = dt;
            gvIssues.DataBind();
        }

        private void LoadMaintTable()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT m.MaintenanceID, m.BusID,
                         m.ServiceType, m.DatePerformed,
                         m.NextDueDate, m.MechanicName,
                         m.Cost,
                         DATEDIFF(day, GETDATE(), m.NextDueDate) 
                             AS DaysUntilDue
                  FROM MaintenanceLog m
                  ORDER BY m.NextDueDate ASC");

            gvMaint.DataSource = dt;
            gvMaint.DataBind();
        }

        private void LoadStatCards()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT 
                    SUM(CASE WHEN DATEDIFF(day,GETDATE(),NextDueDate) < 0 
                        THEN 1 ELSE 0 END) AS Overdue,
                    SUM(CASE WHEN DATEDIFF(day,GETDATE(),NextDueDate) 
                        BETWEEN 0 AND 7 
                        THEN 1 ELSE 0 END) AS DueSoon,
                    SUM(CASE WHEN DATEDIFF(day,GETDATE(),NextDueDate) > 7 
                        THEN 1 ELSE 0 END) AS OK,
                    COUNT(*) AS Total
                  FROM MaintenanceLog");

            if (dt.Rows.Count > 0)
            {
                lblOverdue.Text  = 
                    dt.Rows[0]["Overdue"].ToString();
                lblDueSoon.Text  = 
                    dt.Rows[0]["DueSoon"].ToString();
                lblOK.Text       = 
                    dt.Rows[0]["OK"].ToString();
                lblJobsDone.Text = 
                    dt.Rows[0]["Total"].ToString();
            }
        }

        private void LoadBusDropdowns()
        {
            DataTable dt = DBHelper.GetData(
                "SELECT BusID FROM Bus ORDER BY BusID");

            ddlMaintBus.DataSource     = dt;
            ddlMaintBus.DataTextField  = "BusID";
            ddlMaintBus.DataValueField = "BusID";
            ddlMaintBus.DataBind();
            ddlMaintBus.Items.Insert(0, "-- Select Bus --");

            ddlIssueBus.DataSource     = dt;
            ddlIssueBus.DataTextField  = "BusID";
            ddlIssueBus.DataValueField = "BusID";
            ddlIssueBus.DataBind();
            ddlIssueBus.Items.Insert(0, "-- Select Bus --");
        }

        protected void btnLogService_Click(object sender, EventArgs e)
        {
            if (ddlMaintBus.SelectedValue == "-- Select Bus --" ||
                             txtDatePerformed.Text.Trim() == "" ||
                                   txtNextDue.Text.Trim() == "" ||
                                  txtMechanic.Text.Trim() == "")
            {
                lblMaintMsg.Text =
                    "⚠️ Please fill in all required fields.";
                return;
            }

            // Date performed — must be valid and not in future
            DateTime dateDone;
            if (!DateTime.TryParse(txtDatePerformed.Text.Trim(),
                out dateDone))
            {
                lblMaintMsg.Text =
                    "⚠️ Date performed must be a valid date.";
                return;
            }
            if (dateDone > DateTime.Today)
            {
                lblMaintMsg.Text =
                    "⚠️ Date performed cannot be in the future.";
                return;
            }

            // Next due date — must be after date performed
            DateTime nextDue;
            if (!DateTime.TryParse(txtNextDue.Text.Trim(),
                out nextDue))
            {
                lblMaintMsg.Text =
                    "⚠️ Next due date must be a valid date.";
                return;
            }
            if (nextDue <= dateDone)
            {
                lblMaintMsg.Text =
                    "⚠️ Next due date must be after the " +
                    "date performed.";
                return;
            }

            // Cost — must be a valid number
            decimal maintCost = 0;
            if (txtCost.Text.Trim() != "" &&
                !decimal.TryParse(txtCost.Text.Trim(),
                    out maintCost))
            {
                lblMaintMsg.Text =
                    "⚠️ Cost must be a valid number (e.g. 1500.00).";
                return;
            }
            if (maintCost < 0)
            {
                lblMaintMsg.Text =
                    "⚠️ Cost cannot be negative.";
                return;
            }

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@BusID",    
                        ddlMaintBus.SelectedValue),
                    new SqlParameter("@Service",  
                        ddlService.SelectedValue),
                    new SqlParameter("@DateDone", 
                        DateTime.Parse(txtDatePerformed.Text.Trim())),
                    new SqlParameter("@NextDue",  
                        DateTime.Parse(txtNextDue.Text.Trim())),
                    new SqlParameter("@Mech",     
                        txtMechanic.Text.Trim()),
                    new SqlParameter("@Cost",     
                        decimal.Parse(txtCost.Text.Trim() == "" 
                            ? "0" : txtCost.Text.Trim())),
                };

                DBHelper.Execute(
                    @"INSERT INTO MaintenanceLog
                      (BusID,ServiceType,DatePerformed,
                       NextDueDate,MechanicName,Cost)
                      VALUES
                      (@BusID,@Service,@DateDone,
                       @NextDue,@Mech,@Cost)", p);

                // Update bus status back to Active
                DBHelper.Execute(
                    @"UPDATE Bus SET Status='Active'
                      WHERE BusID=@BusID",
                    new SqlParameter[] {
                        new SqlParameter("@BusID",
                            ddlMaintBus.SelectedValue)
                    });

                lblMaintMsg.Text = "✅ Service record saved for " + 
                    ddlMaintBus.SelectedValue;

                txtDatePerformed.Text = "";
                txtNextDue.Text       = "";
                txtMechanic.Text      = "";
                txtCost.Text          = "";

                LoadMaintTable();
                LoadStatCards();
            }
            catch (Exception ex)
            {
                lblMaintMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }

        protected void btnReportIssue_Click(
    object sender, EventArgs e)
        {
            if (ddlIssueBus.SelectedValue ==
                    "-- Select Bus --" ||
                txtIssueDate.Text.Trim() == "")
            {
                lblIssueMsg.Text =
                    "⚠️ Please select a bus " +
                    "and enter a date.";
                return;
            }

            DateTime issueDate;
            if (!DateTime.TryParse(
                txtIssueDate.Text.Trim(), out issueDate))
            {
                lblIssueMsg.Text =
                    "⚠️ Please enter a valid date " +
                    "(e.g. 2026-08-14).";
                return;
            }

            if (issueDate > DateTime.Today)
            {
                lblIssueMsg.Text =
                    "⚠️ Date cannot be in the future.";
                return;
            }

            string priority =
                ddlPriority.SelectedValue;

            try
            {
                // Save issue to MaintenanceIssues table
                DBHelper.Execute(
                    @"INSERT INTO MaintenanceIssues
              (BusID, ReportedBy, IssueType,
               Priority, DateReported, Notes)
              VALUES
              (@BusID, @By, @Type,
               @Priority, @Date, @Notes)",
                    new SqlParameter[]
                    {
                new SqlParameter("@BusID",
                    ddlIssueBus.SelectedValue),
                new SqlParameter("@By",
                    Session["Username"].ToString()),
                new SqlParameter("@Type",
                    ddlIssueType.SelectedValue),
                new SqlParameter("@Priority",
                    priority),
                new SqlParameter("@Date",
                    issueDate),
                new SqlParameter("@Notes",
                    txtIssueNotes.Text.Trim() == ""
                    ? (object)DBNull.Value
                    : txtIssueNotes.Text.Trim()),
                    });

                // Update bus status based on priority
                string newStatus =
                    priority == "High"
                    ? "Maintenance" : "Active";

                DBHelper.Execute(
                    @"UPDATE Bus SET Status = @Status
              WHERE BusID = @BusID",
                    new SqlParameter[]
                    {
                new SqlParameter("@Status",
                    newStatus),
                new SqlParameter("@BusID",
                    ddlIssueBus.SelectedValue),
                    });

                lblIssueMsg.Text =
                    "✅ Issue reported for " +
                    ddlIssueBus.SelectedValue +
                    " — " + ddlIssueType.SelectedValue +
                    ". " +
                    (priority == "High"
                        ? "Bus status set to Maintenance."
                        : "Bus remains active.");

                txtIssueDate.Text = "";
                txtIssueNotes.Text = "";

                LoadIssuesTable();
                LoadStatCards();
                LoadMaintTable();
            }
            catch (Exception ex)
            {
                lblIssueMsg.Text =
                    "⚠️ Error: " + ex.Message;
            }
        }

        // Mark issue as resolved
        protected void gvIssues_RowCommand(
            object sender,
            GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ResolveIssue")
            {
                DBHelper.Execute(
                    @"UPDATE MaintenanceIssues
              SET Status = 'Resolved'
              WHERE IssueID = @ID",
                    new SqlParameter[]
                    {
                new SqlParameter("@ID",
                    e.CommandArgument.ToString())
                    });

                lblIssueMsg.Text =
                    "✅ Issue marked as resolved.";

                LoadIssuesTable();
            }
        }
    }
}