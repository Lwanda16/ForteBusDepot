using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechGurusGroup13
{
    public partial class PortalMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            string role = Session["Role"].ToString();

            // Show correct dropdown panel
            pnlUserOptions.Visible =
                (role == "driver" || role == "passenger");
            pnlAdminOptions.Visible =
                (role == "admin");
        }

        public string GetName()
        {
            return Session["Username"] != null
                ? Session["Username"].ToString() : "User";
        }

        public string GetInitial()
        {
            string n = GetName();
            return n.Length > 0
                ? n[0].ToString().ToUpper() : "U";
        }

        public string GetRoleLabel()
        {
            if (Session["Role"] == null) return "";
            switch (Session["Role"].ToString())
            {
                case "driver": return "Bus Driver";
                case "passenger": return "Passenger";
                case "admin": return "System Administrator";
                default: return "";
            }
        }
    }
}