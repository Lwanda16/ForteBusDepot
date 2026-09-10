using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;

namespace TechGurusGroup13
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }
        }

        // Called inline from .aspx
        public string GetName()
        {
            return Session["Username"] != null
                ? Session["Username"].ToString() : "Admin";
        }

        public string GetInitial()
        {
            string n = GetName();
            return n.Length > 0
                ? n[0].ToString().ToUpper() : "A";
        }
    }
}