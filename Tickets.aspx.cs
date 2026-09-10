using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechGurusGroup13
{
    public partial class Tickets : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnIssueTicket_Click(object sender, EventArgs e)
        {
            if (txtFare.Text != "" && txtOrigin.Text != "")
            {
                string ticketNo = "TKT-" + DateTime.Now.ToString("yyyyMMddHHmm");
                lblTicketMsg.Text = "✅ Ticket issued successfully — " + ticketNo;
                txtPassengerName.Text = "";
                txtFare.Text = "";
                txtOrigin.Text = "";
            }
            else
            {
                lblTicketMsg.Text = "⚠️ Please fill in Fare and Origin Stop.";
            }
        }
    }
}