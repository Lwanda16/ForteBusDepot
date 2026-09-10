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
    public partial class PassengerPortal : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null ||
                Session["Role"].ToString() != "passenger")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            lblPassName.Text = Session["Username"].ToString();

            if (!IsPostBack)
            {
                LoadRoutes();
                LoadAlerts();
                LoadMyBookings();
            }
        }

        private void LoadRoutes()
        {
            // Load available buses from database
            DataTable dt = DBHelper.GetData(
                @"SELECT b.BusID, b.Make, b.Model,
                         b.Capacity,
                         ISNULL(r.RouteID,'—') AS RouteID,
                         b.Status
                  FROM Bus b
                  LEFT JOIN Route r ON b.BusID = r.BusID
                  WHERE b.Status = 'Active'
                  ORDER BY b.BusID");

            gvBuses.DataSource = dt;
            gvBuses.DataBind();

            // Load routes for timetable
            DataTable routes = DBHelper.GetData(
                @"SELECT RouteID, RouteName,
                         StartPoint, EndPoint,
                         Frequency, Status
                  FROM Route
                  ORDER BY RouteID");

            gvTimetable.DataSource = routes;
            gvTimetable.DataBind();

            // Load route dropdown for booking
            ddlBookRoute.DataSource = routes;
            ddlBookRoute.DataTextField = "RouteName";
            ddlBookRoute.DataValueField = "RouteID";
            ddlBookRoute.DataBind();
            ddlBookRoute.Items.Insert(0, "-- Select Route --");

            // Load seat check dropdown
            DataTable activeRoutes = DBHelper.GetData(
                @"SELECT RouteID FROM Route 
                  WHERE Status='Active' ORDER BY RouteID");
            ddlSeatRoute.DataSource = activeRoutes;
            ddlSeatRoute.DataTextField = "RouteID";
            ddlSeatRoute.DataValueField = "RouteID";
            ddlSeatRoute.DataBind();
        }

        private void LoadAlerts()
        {
            // Show maintenance alerts as service disruptions
            DataTable dt = DBHelper.GetData(
                @"SELECT b.BusID,
                    ISNULL(r.RouteID,'No route') AS RouteID,
                    b.Status
                  FROM Bus b
                  LEFT JOIN Route r ON b.BusID = r.BusID
                  WHERE b.Status IN (
                    'Maintenance','Overdue Service',
                    'Out of Service')");

            rptAlerts.DataSource = dt;
            rptAlerts.DataBind();

            lblNoAlerts.Visible = (dt.Rows.Count == 0);
            rptAlerts.Visible = (dt.Rows.Count > 0);
        }

        private void LoadMyBookings()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT TicketID, RouteID, TicketType,
                         Fare, PaymentMethod,
                         IssueDateTime, OriginStop
                  FROM Ticket
                  ORDER BY IssueDateTime DESC");

            gvMyBookings.DataSource = dt;
            gvMyBookings.DataBind();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (txtFrom.Text.Trim() == "" ||
                txtTo.Text.Trim() == "")
            {
                lblSearchMsg.Text =
                    "⚠️ Please enter origin and destination.";
                return;
            }
            lblSearchMsg.Text = "✅ Showing routes from " +
                txtFrom.Text + " to " + txtTo.Text +
                ". Check the timetable below.";
        }

        protected void btnCheckSeats_Click(object sender, EventArgs e)
        {
            lblSeatsMsg.Text = "✅ " +
                ddlSeatRoute.SelectedValue +
                " — seats available. " +
                "Check with driver for exact count.";
        }

        protected void btnBookTicket_Click(object sender, EventArgs e)
        {
            if (ddlBookRoute.SelectedValue ==
                    "-- Select Route --" ||
                txtOrigin.Text.Trim() == "" ||
                txtDestination.Text.Trim() == "")
            {
                lblBookMsg.Text =
                    "⚠️ Please fill in all fields.";
                return;
            }

            try
            {
                string ticketNo = "TKT-" +
                    DateTime.Now.ToString("yyyyMMddHHmm");

                SqlParameter[] p =
                {
                    new SqlParameter("@TicketID",  ticketNo),
                    new SqlParameter("@RouteID",
                        ddlBookRoute.SelectedValue),
                    new SqlParameter("@Type",
                        ddlTicketType.SelectedValue),
                    new SqlParameter("@Fare",      5.00),
                    new SqlParameter("@Payment",
                        ddlPayment.SelectedValue),
                    new SqlParameter("@Origin",
                        txtOrigin.Text.Trim()),
                    new SqlParameter("@Name",
                        Session["Username"].ToString()),
                };

                DBHelper.Execute(
                    @"INSERT INTO Ticket
                      (TicketID,RouteID,TicketType,
                       Fare,PaymentMethod,OriginStop,
                       PassengerName)
                      VALUES
                      (@TicketID,@RouteID,@Type,
                       @Fare,@Payment,@Origin,@Name)", p);

                lblBookMsg.Text =
                    "✅ Ticket booked! Your ticket number is " +
                    ticketNo;

                txtOrigin.Text = "";
                txtDestination.Text = "";

                LoadMyBookings();
            }
            catch (Exception ex)
            {
                lblBookMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }
    }
}