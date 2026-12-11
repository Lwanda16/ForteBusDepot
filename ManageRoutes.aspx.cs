using System;
using System.Data;
using System.Data.SqlClient;

namespace TechGurusGroup13
{
    public partial class ManageRoutes : System.Web.UI.Page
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
                LoadRouteTable();
                LoadBusDropdown();
                LoadRouteDropdown();
            }
        }

        private void LoadRouteTable()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT r.RouteID, r.RouteName,
                         r.StartPoint, r.EndPoint,
                         r.TotalStops, r.Distance,
                         r.Frequency, r.Status,
                         ISNULL(r.BusID,'—') AS AssignedBus
                  FROM Route r
                  ORDER BY r.RouteID");

            gvRoutes.DataSource = dt;
            gvRoutes.DataBind();
        }

        private void LoadBusDropdown()
        {
            DataTable dt = DBHelper.GetData(
                @"SELECT BusID,
                 BusID + ' (' + Make +
                 ' ' + Model + ')'
                     AS DisplayName
          FROM Bus
          WHERE Status = 'Active'
          ORDER BY BusID");

            ddlAssignBus.DataSource = dt;
            ddlAssignBus.DataTextField = "DisplayName";
            ddlAssignBus.DataValueField = "BusID";
            ddlAssignBus.DataBind();
            ddlAssignBus.Items.Insert(
                0, "-- Select Active Bus --");
        }

        private void LoadRouteDropdown()
        {
            DataTable dtRoutes = DBHelper.GetData(
                @"SELECT RouteID
          FROM Route
          ORDER BY RouteID");

            ddlAssignRoute.DataSource = dtRoutes;
            ddlAssignRoute.DataTextField = "RouteID";
            ddlAssignRoute.DataValueField = "RouteID";
            ddlAssignRoute.DataBind();
            ddlAssignRoute.Items.Insert(0, "-- Select Route --");
        }

        protected void btnCreateRoute_Click(object sender, EventArgs e)
        {
            if (txtRouteID.Text.Trim() == "" ||
              txtRouteName.Text.Trim() == "" ||
                  txtStart.Text.Trim() == "" ||
                    txtEnd.Text.Trim() == "")
            {
                lblRouteMsg.Text =
                    "⚠️ Route ID, name, start and end " +
                    "point are required.";
                return;
            }

            // Route ID format — must be R followed by 2 digits
            if (!System.Text.RegularExpressions.Regex.IsMatch(
                txtRouteID.Text.Trim().ToUpper(),
                @"^R\d{2}$"))
            {
                lblRouteMsg.Text =
                    "⚠️ Route ID must follow the format RXX " +
                    "(e.g. R08).";
                return;
            }

            // Total stops — must be a valid number
            int stops;
            if (txtStops.Text.Trim() != "" &&
                (!int.TryParse(txtStops.Text.Trim(), out stops)
                || stops < 1))
            {
                lblRouteMsg.Text =
                    "⚠️ Total stops must be a whole number " +
                    "greater than 0.";
                return;
            }

            // Distance — must be a valid decimal
            decimal dist;
            if (txtDistance.Text.Trim() != "" &&
                (!decimal.TryParse(txtDistance.Text.Trim(),
                    out dist) || dist <= 0))
            {
                lblRouteMsg.Text =
                    "⚠️ Distance must be a number greater than 0 " +
                    "(e.g. 22.5).";
                return;
            }

            // Start and end point cannot be the same
            if (txtStart.Text.Trim().ToLower() ==
                txtEnd.Text.Trim().ToLower())
            {
                lblRouteMsg.Text =
                    "⚠️ Start point and end point cannot be " +
                    "the same location.";
                return;
            }

            try
            {
                SqlParameter[] p =
                {
                    new SqlParameter("@RouteID",
                        txtRouteID.Text.Trim().ToUpper()),
                    new SqlParameter("@RouteName",
                        txtRouteName.Text.Trim()),
                    new SqlParameter("@Start",
                        txtStart.Text.Trim()),
                    new SqlParameter("@End",
                        txtEnd.Text.Trim()),
                    new SqlParameter("@Stops",
                        int.Parse(txtStops.Text.Trim() == ""
                            ? "0" : txtStops.Text.Trim())),
                    new SqlParameter("@Distance",
                        decimal.Parse(txtDistance.Text.Trim() == ""
                            ? "0" : txtDistance.Text.Trim())),
                    new SqlParameter("@Freq",
                        ddlFrequency.SelectedValue),
                    new SqlParameter("@Status",
                        ddlRouteStatus.SelectedValue),
                };

                DBHelper.Execute(
                    @"INSERT INTO Route 
                      (RouteID,RouteName,StartPoint,EndPoint,
                       TotalStops,Distance,Frequency,Status)
                      VALUES
                      (@RouteID,@RouteName,@Start,@End,
                       @Stops,@Distance,@Freq,@Status)", p);

                lblRouteMsg.Text = "✅ Route " +
                    txtRouteID.Text.Trim().ToUpper() +
                    " created successfully.";

                txtRouteID.Text = "";
                txtRouteName.Text = "";
                txtStart.Text = "";
                txtEnd.Text = "";
                txtStops.Text = "";
                txtDistance.Text = "";

                LoadRouteTable();
                LoadBusDropdown();
                LoadRouteDropdown();
            }
            catch (Exception ex)
            {
                if (ex.Message.Contains("PRIMARY KEY"))
                    lblRouteMsg.Text = "⚠️ Route ID already exists.";
                else
                    lblRouteMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }

        protected void btnAssignRoute_Click(object sender, EventArgs e)
        {
            if (ddlAssignRoute.SelectedValue == "-- Select Route --" ||
                ddlAssignRoute.SelectedValue == "" ||
                ddlAssignBus.SelectedValue == "-- Select Active Bus --" ||
                ddlAssignBus.SelectedValue == "")
            {
                lblAssignMsg.Text = "⚠️ Please select both a route and a bus.";
                return;
            }

            try
            {
                SqlParameter[] p =
                {
            new SqlParameter("@BusID", ddlAssignBus.SelectedValue),
            new SqlParameter("@RouteID", ddlAssignRoute.SelectedValue)
        };

                DBHelper.Execute(
                    @"UPDATE Route SET BusID=@BusID WHERE RouteID=@RouteID", p);

                lblAssignMsg.Text = "✅ Bus " + ddlAssignBus.SelectedValue +
                                    " assigned to route " + ddlAssignRoute.SelectedValue + " successfully.";

                LoadRouteTable();
            }
            catch (Exception ex)
            {
                lblAssignMsg.Text = "⚠️ Error: " + ex.Message;
            }
        }
    }
}