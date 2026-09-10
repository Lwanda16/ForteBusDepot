using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechGurusGroup13
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // If user is already logged in
            // send them straight to their portal
            if (Session["Role"] != null)
            {
                string role = Session["Role"].ToString();
                if (role == "admin")
                    Response.Redirect("~/Dashboard.aspx");
                else if (role == "driver")
                    Response.Redirect("~/DriverPortal.aspx");
                else if (role == "passenger")
                    Response.Redirect("~/PassengerPortal.aspx");
            }
        }
    }
}