using System;
using System.Data;
using System.Web.UI;

namespace TechGurusGroup13
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Load home-page statistics.
            // Logged-in users are now allowed to view this page.
            LoadStats();
        }

        private void LoadStats()
        {
            try
            {
                // Total buses
                DataTable buses = DBHelper.GetData(
                    "SELECT COUNT(*) AS Total FROM Bus");

                litBuses.Text =
                    buses.Rows.Count > 0
                    ? buses.Rows[0]["Total"].ToString() + "+"
                    : "0";

                // Active routes
                DataTable routes = DBHelper.GetData(
                    @"SELECT COUNT(*) AS Total
                      FROM Route
                      WHERE Status = 'Active'");

                litRoutes.Text =
                    routes.Rows.Count > 0
                    ? routes.Rows[0]["Total"].ToString()
                    : "0";

                // Registered drivers
                DataTable drivers = DBHelper.GetData(
                    "SELECT COUNT(*) AS Total FROM Driver");

                litDrivers.Text =
                    drivers.Rows.Count > 0
                    ? drivers.Rows[0]["Total"].ToString()
                    : "0";

                // Registered passengers
                DataTable passengers = DBHelper.GetData(
                    @"SELECT COUNT(*) AS Total
                      FROM Users
                      WHERE Role = 'passenger'
                      AND IsActive = 1");

                litPassengers.Text =
                    passengers.Rows.Count > 0
                    ? passengers.Rows[0]["Total"].ToString() + "+"
                    : "0";
            }
            catch
            {
                litBuses.Text = "—";
                litRoutes.Text = "—";
                litDrivers.Text = "—";
                litPassengers.Text = "—";
            }
        }
    }
}