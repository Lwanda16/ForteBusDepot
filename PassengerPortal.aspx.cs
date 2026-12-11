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
    public partial class PassengerPortal : Page
    {
        private decimal GetFare(string ticketType)
        {
            switch (ticketType)
            {
                case "Single": return 5.00m;
                case "Return": return 9.00m;
                case "Day Pass": return 15.00m;
                case "Weekly": return 60.00m;
                case "Monthly": return 200.00m;
                default: return 5.00m;
            }
        }

        public string GetBusStatusClass(string status)
        {
            switch (status)
            {
                case "Active":
                    return "tag tag-green";
                case "Maintenance":
                case "Overdue Service":
                    return "tag tag-amber";
                default:
                    return "tag tag-red";
            }
        }

        protected void Page_Load(
            object sender, EventArgs e)
        {
            if (Session["Role"] == null ||
                Session["Role"].ToString() != "passenger")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            lblPassName.Text =
                Session["Username"].ToString();

            if (!IsPostBack)
            {
                LoadAlerts();
                LoadBuses();
                LoadRouteDropdowns();
                LoadMyBookings();
                hfActiveSection.Value = "secAlerts";
                hfOpenModal.Value = "";
            }
        }

        private void LoadAlerts()
        {
            // Load from ServiceAlerts table
            // (posted by admin)
            DataTable alerts = DBHelper.GetData(
                @"SELECT AlertID, AlertType,
                 AlertMessage,
                 ISNULL(RouteID,'All Routes')
                     AS RouteID,
                 PostedOn
          FROM ServiceAlerts
          WHERE IsActive = 1
          AND CAST(PostedOn AS DATE) = CAST(GETDATE() AS DATE)
          ORDER BY PostedOn DESC");

            // Load buses that are off-road
            // (status-based automatic alerts)
            DataTable busFaults = DBHelper.GetData(
                @"SELECT b.BusID,
                 ISNULL(r.RouteID,'No route')
                     AS RouteID,
                 b.Status
          FROM Bus b
          LEFT JOIN Route r
            ON b.BusID = r.BusID
          WHERE b.Status IN (
              'Maintenance',
              'Overdue Service',
              'Out of Service')");

            // Show service alerts from admin
            rptAlerts.DataSource = alerts;
            rptAlerts.DataBind();

            // Show automatic bus fault alerts
            rptBusFaults.DataSource = busFaults;
            rptBusFaults.DataBind();

            // Only show "all clear" if both are empty
            lblNoAlerts.Visible =
                (alerts.Rows.Count == 0 &&
                 busFaults.Rows.Count == 0);

            rptAlerts.Visible = (alerts.Rows.Count > 0);
            rptBusFaults.Visible = (busFaults.Rows.Count > 0);
        }

        private void LoadBuses()
        {
            DataTable stats = DBHelper.GetData(
                @"SELECT
                    COUNT(*) AS Total,
                    SUM(CASE WHEN Status='Active'
                        THEN 1 ELSE 0 END) AS Active,
                    SUM(CASE WHEN Status IN (
                        'Maintenance',
                        'Overdue Service')
                        THEN 1 ELSE 0 END) AS InMaint
                  FROM Bus");

            if (stats.Rows.Count > 0)
            {
                lblTotalBusCount.Text =
                    stats.Rows[0]["Total"].ToString();
                lblActiveBusCount.Text =
                    stats.Rows[0]["Active"].ToString();
                lblMaintBusCount.Text =
                    stats.Rows[0]["InMaint"].ToString();
            }

            DataTable dt = DBHelper.GetData(
                @"SELECT b.BusID, b.Make, b.Model,
                         b.Capacity, b.Status,
                         ISNULL(r.RouteID,'Not Assigned')
                             AS AssignedRoute
                  FROM Bus b
                  LEFT JOIN Route r
                    ON b.BusID = r.BusID
                  ORDER BY b.Status, b.BusID");

            gvBuses.DataSource = dt;
            gvBuses.DataBind();
        }

        private void LoadRouteDropdowns()
        {
            DataTable routes = DBHelper.GetData(
                @"SELECT RouteID,
                    RouteID + ' — ' + RouteName
                        AS DisplayName
                  FROM Route
                  WHERE Status = 'Active'
                  ORDER BY RouteID");

            ddlBookRoute.DataSource = routes;
            ddlBookRoute.DataTextField = "DisplayName";
            ddlBookRoute.DataValueField = "RouteID";
            ddlBookRoute.DataBind();
            ddlBookRoute.Items.Insert(
                0, "-- Select a route --");

            ddlSeatRoute.DataSource = routes;
            ddlSeatRoute.DataTextField = "DisplayName";
            ddlSeatRoute.DataValueField = "RouteID";
            ddlSeatRoute.DataBind();
            ddlSeatRoute.Items.Insert(
                0, "-- Select a route --");

            LoadTimetable("");
        }

        private void LoadTimetable(string searchTerm)
        {
            string query;
            SqlParameter[] p = null;

            if (string.IsNullOrEmpty(searchTerm))
            {
                query =
                    @"SELECT RouteID, RouteName,
                             StartPoint, EndPoint,
                             Frequency, Status
                      FROM Route
                      ORDER BY RouteID";
            }
            else
            {
                query =
                    @"SELECT RouteID, RouteName,
                             StartPoint, EndPoint,
                             Frequency, Status
                      FROM Route
                      WHERE StartPoint LIKE @Search
                         OR EndPoint   LIKE @Search
                         OR RouteName  LIKE @Search
                         OR RouteID    LIKE @Search
                      ORDER BY RouteID";

                p = new SqlParameter[]
                {
                    new SqlParameter("@Search",
                        "%" + searchTerm + "%")
                };
            }

            DataTable dt = p == null
                ? DBHelper.GetData(query)
                : DBHelper.GetData(query, p);

            gvTimetable.DataSource = dt;
            gvTimetable.DataBind();
        }

        private void LoadMyBookings()
        {
            string name =
                Session["Username"].ToString();

            // Show tickets from the last 6 months only
            DataTable dt = DBHelper.GetData(
                @"SELECT TicketID, IssueDateTime
          FROM Ticket
          WHERE PassengerName = @Name
          AND   IssueDateTime >= DATEADD(
                    MONTH, -6, GETDATE())
          ORDER BY IssueDateTime DESC",
                new SqlParameter[]
                {
            new SqlParameter("@Name", name)
                });

            gvMyBookings.DataSource = dt;
            gvMyBookings.DataBind();

            // Show how many bookings and the period
            lblBookingsInfo.Text =
                dt.Rows.Count > 0
                ? "Showing " + dt.Rows.Count +
                  " booking(s) from the last 6 months."
                : "";
        }

        // ── SEARCH ROUTES ─────────────────────────────────
        protected void btnSearch_Click(
            object sender, EventArgs e)
        {
            lblSearchMsg.Text = "";
            string from = txtFrom.Text.Trim();
            string to = txtTo.Text.Trim();
            string searchTerm = from != "" ? from
                              : to != "" ? to : "";

            LoadTimetable(searchTerm);

            if (searchTerm != "")
                lblSearchMsg.Text =
                    "✅ Showing routes from " +
                    from + " to " + to +
                    ". Check the timetable below.";

            // Stay on search section
            hfActiveSection.Value = "secSearch";
        }

        // ── BOOK BUTTON FROM TIMETABLE ────────────────────
        protected void gvTimetable_RowCommand(
            object sender,
            GridViewCommandEventArgs e)
        {
            if (e.CommandName == "BookRoute")
            {
                string routeID =
                    e.CommandArgument.ToString();

                // Reload dropdowns first
                LoadRouteDropdowns();

                // Pre-select route
                if (ddlBookRoute.Items.FindByValue(
                    routeID) != null)
                {
                    ddlBookRoute.ClearSelection();
                    ddlBookRoute.Items
                        .FindByValue(routeID)
                        .Selected = true;
                }

                // Make sure book form is visible
                pnlBookForm.Visible = true;
                pnlTicketDone.Visible = false;

                // Tell JavaScript to switch to
                // book section after page loads
                hfActiveSection.Value = "secBook";
            }
        }

        // ── CHECK SEAT AVAILABILITY ───────────────────────
        protected void btnCheckSeats_Click(
            object sender, EventArgs e)
        {
            hfActiveSection.Value = "secSeats";
            lblSeatsMsg.Text = "";
            pnlSeatResult.Visible = false;

            if (ddlSeatRoute.SelectedValue == "" ||
                ddlSeatRoute.SelectedValue ==
                    "-- Select a route --")
            {
                lblSeatsMsg.Text =
                    "⚠️ Please select a route.";
                return;
            }

            string routeID =
                ddlSeatRoute.SelectedValue;

            DataTable rt = DBHelper.GetData(
                @"SELECT r.RouteID, r.RouteName,
                         r.BusID,
                         ISNULL(b.Capacity, 0)
                             AS Capacity
                  FROM Route r
                  LEFT JOIN Bus b
                    ON r.BusID = b.BusID
                  WHERE r.RouteID = @RouteID",
                new SqlParameter[]
                {
                    new SqlParameter("@RouteID",routeID)
                });

            if (rt.Rows.Count == 0)
            {
                lblSeatsMsg.Text =
                    "⚠️ Route not found.";
                return;
            }

            int capacity = Convert.ToInt32(
                rt.Rows[0]["Capacity"]);
            string busID =
                rt.Rows[0]["BusID"] == DBNull.Value
                ? "Not Assigned"
                : rt.Rows[0]["BusID"].ToString();

            DataTable tk = DBHelper.GetData(
                @"SELECT COUNT(*) AS Sold
                  FROM Ticket
                  WHERE RouteID = @RouteID
                  AND CAST(IssueDateTime AS DATE)
                    = CAST(GETDATE() AS DATE)",
                new SqlParameter[]
                {
                    new SqlParameter("@RouteID",routeID)
                });

            int sold = Convert.ToInt32(
                tk.Rows[0]["Sold"]);
            int available = capacity > 0
                ? Math.Max(0, capacity - sold) : 0;

            string status, statusColor;

            if (capacity == 0)
            {
                status = "⚠️ No bus assigned";
                statusColor = "color:#8B2020;";
            }
            else if (available == 0)
            {
                status = "🔴 Fully booked today";
                statusColor = "color:#8B2020;";
            }
            else if (available <= capacity * 0.2)
            {
                status = "🟡 Filling up — book now";
                statusColor = "color:#7A5000;";
            }
            else
            {
                status = "🟢 Good availability";
                statusColor = "color:#1C3D1E;";
            }

            lblSeatRoute.Text =
                rt.Rows[0]["RouteID"] + " — " +
                rt.Rows[0]["RouteName"];
            lblSeatBus.Text = busID;
            lblSeatCapacity.Text = capacity.ToString();
            lblTicketsSold.Text = sold.ToString();
            lblSeatsLeft.Text = available.ToString();
            lblSeatStatus.Text =
                "<span style='" + statusColor +
                "font-weight:700;'>" +
                status + "</span>";

            if (ddlBookRoute.Items.FindByValue(
                routeID) != null)
            {
                ddlBookRoute.ClearSelection();
                ddlBookRoute.Items
                    .FindByValue(routeID)
                    .Selected = true;
            }

            pnlSeatResult.Visible = true;
        }

        protected void btnGoBook_Click(
            object sender, EventArgs e)
        {
            pnlBookForm.Visible = true;
            pnlTicketDone.Visible = false;
            hfActiveSection.Value = "secBook";
        }

        // ── BOOK TICKET ───────────────────────────────────
        protected void btnBookTicket_Click(object sender, EventArgs e)
{
    hfActiveSection.Value = "secBook";
    lblBookErr.Text = "";

    string routeID    = ddlBookRoute.SelectedValue;
    string ticketType = ddlTicketType.SelectedValue;
    string origin     = txtOrigin.Text.Trim();
    string dest       = txtDestination.Text.Trim();
    string payment    = "Card";
    string name       = Session["Username"].ToString();

    if (routeID == "" || routeID == "-- Select a route --")
    {
        lblBookErr.Text = "⚠️ Please select a route.";
        return;
    }
    if (ticketType == "")
    {
        lblBookErr.Text = "⚠️ Please choose a ticket type.";
        return;
    }
    if (origin == "")
    {
        lblBookErr.Text = "⚠️ Please enter your origin stop.";
        return;
    }
    if (dest == "")
    {
        lblBookErr.Text = "⚠️ Please enter your destination.";
        return;
    }

    string cardName = (Request.Form["txtCardName"] ?? "").Trim();
    string cardNum  = (Request.Form["txtCardNum"] ?? "").Replace(" ", "");
    string expiry   = (Request.Form["txtCardExpiry"] ?? "").Trim();
    string cvv      = (Request.Form["txtCardCVV"] ?? "").Trim();

    DateTime expDate;
    if (cardName == "" ||
        !System.Text.RegularExpressions.Regex.IsMatch(cardNum, @"^\d{16}$") ||
        !System.Text.RegularExpressions.Regex.IsMatch(cvv, @"^\d{3}$") ||
        !DateTime.TryParseExact(expiry, "MM/yy",
            System.Globalization.CultureInfo.InvariantCulture,
            System.Globalization.DateTimeStyles.None, out expDate))
    {
        lblBookErr.Text = "⚠️ Please enter valid card details.";
        return;
    }
    if (expDate.AddMonths(1) <= DateTime.Today)
    {
        lblBookErr.Text = "⚠️ This card has expired.";
        return;
    }

    decimal fare = GetFare(ticketType);
    string ticketNo = "TKT-" + DateTime.Now.ToString("yyyyMMddHHmm");

    // ── Find the bus on this route and today's driver ──
    object busID = DBNull.Value;
    object drvID = DBNull.Value;
    string busText = "To be assigned";
    string drvText = "To be assigned";

    DataTable asg = DBHelper.GetData(
        @"SELECT r.BusID, s.DriverID, d.FullName AS DriverName
          FROM Route r
          OUTER APPLY (SELECT TOP 1 DriverID
                       FROM Shift
                       WHERE RouteID = r.RouteID
                         AND ShiftDate = CAST(GETDATE() AS DATE)
                       ORDER BY ShiftStart) s
          LEFT JOIN Driver d ON d.DriverID = s.DriverID
          WHERE r.RouteID = @R",
        new SqlParameter[] { new SqlParameter("@R", routeID) });

    if (asg.Rows.Count > 0)
    {
        if (asg.Rows[0]["BusID"] != DBNull.Value)
        {
            busID   = asg.Rows[0]["BusID"];
            busText = asg.Rows[0]["BusID"].ToString();
        }
        if (asg.Rows[0]["DriverID"] != DBNull.Value)
        {
            drvID   = asg.Rows[0]["DriverID"];
            drvText = asg.Rows[0]["DriverName"].ToString();
        }
    }

    try
    {
        DBHelper.Execute(
            @"INSERT INTO Ticket
              (TicketID, RouteID, TicketType, Fare, PaymentMethod,
               OriginStop, PassengerName, BusID, DriverID)
              VALUES
              (@TID, @RID, @Type, @Fare, @Pay,
               @Origin, @Name, @Bus, @Drv)",
            new SqlParameter[]
            {
                new SqlParameter("@TID", ticketNo),
                new SqlParameter("@RID", routeID),
                new SqlParameter("@Type", ticketType),
                new SqlParameter("@Fare", fare),
                new SqlParameter("@Pay", payment),
                new SqlParameter("@Origin", origin),
                new SqlParameter("@Name", name),
                new SqlParameter("@Bus", busID),
                new SqlParameter("@Drv", drvID),
            });

        lblTicketDetails.Text =
            "Ticket No: " + ticketNo +
            "  |  Route: " + routeID +
            "  |  Type: " + ticketType +
            "  |  Fare: R" + fare.ToString("N2") +
            "  |  Bus: " + busText +
            "  |  Driver: " + drvText;

        lblTicketPayInfo.Text =
            "💳 Card payment of R" + fare.ToString("N2") +
            " received. Keep your ticket number as proof of payment.";

        pnlBookForm.Visible = false;
        pnlTicketDone.Visible = true;
        LoadMyBookings();
    }
    catch (Exception ex)
    {
        lblBookErr.Text = "⚠️ Error: " + ex.Message;
    }
}

        protected void btnBookAnother_Click(
            object sender, EventArgs e)
        {
            pnlTicketDone.Visible = false;
            pnlBookForm.Visible = true;
            txtOrigin.Text = "";
            txtDestination.Text = "";
            txtBookDate.Text = "";
            hfActiveSection.Value = "secBook";
        }

        protected void btnViewBookings_Click(
            object sender, EventArgs e)
        {
            LoadMyBookings();
            hfActiveSection.Value = "secBookings";
        }

        // ── SHOW TICKET MODAL ─────────────────────────────
        protected void gvMyBookings_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ShowTicket")
            {
                string ticketID = e.CommandArgument.ToString();

                DataTable dt = DBHelper.GetData(
                    @"SELECT t.TicketID, t.RouteID, t.TicketType, t.Fare,
                     t.PaymentMethod, t.OriginStop, t.IssueDateTime,
                     t.PassengerName,
                     ISNULL(t.BusID, 'To be assigned') AS BusID,
                     ISNULL(d.FullName, 'To be assigned') AS DriverName
              FROM Ticket t
              LEFT JOIN Driver d ON d.DriverID = t.DriverID
              WHERE t.TicketID = @TID",
                    new SqlParameter[] { new SqlParameter("@TID", ticketID) });

                if (dt.Rows.Count == 0) return;

                DataRow r = dt.Rows[0];

                lblModalTicketID.Text = r["TicketID"].ToString();
                lblModalRoute.Text = r["RouteID"].ToString();
                lblModalType.Text = r["TicketType"].ToString();
                lblModalFrom.Text = r["OriginStop"].ToString();
                lblModalFare.Text = Convert.ToDecimal(r["Fare"]).ToString("N2");
                lblModalPayment.Text = r["PaymentMethod"].ToString();
                lblModalDate.Text = Convert.ToDateTime(r["IssueDateTime"])
                                            .ToString("dd MMM yyyy HH:mm");
                lblModalBus.Text = r["BusID"].ToString();
                lblModalDriver.Text = r["DriverName"].ToString();
                lblModalPassenger.Text = r["PassengerName"] == DBNull.Value
                    ? Session["Username"].ToString()
                    : r["PassengerName"].ToString();

                pnlTicketModal.Visible = true;
                hfActiveSection.Value = "secBookings";
                hfOpenModal.Value = "open";
            }
        }

        protected void btnCloseTicket_Click(
            object sender, EventArgs e)
        {
            pnlTicketModal.Visible = false;
            hfActiveSection.Value = "secBookings";
            hfOpenModal.Value = "";
        }
    }
}